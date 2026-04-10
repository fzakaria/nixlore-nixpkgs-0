From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] userborn-import-legacy: seed sub{u,g}id from auto-subuid-map
Date: Fri, 10 Apr 2026 13:04:50 +0000
Message-ID: <508608.patch.3c72e44e1aa2@nixpkgs.nixlore.dev>
In-Reply-To: <508608@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608/commits/3c72e44e1aa2274100095b04586f08088e92a388
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reuse the ranges allocated by update-users-groups.pl instead of letting
userborn reallocate them, which would break ownership of existing
rootless container files.
---
 nixos/tests/userborn-migration.nix            | 22 +++++++-
 .../us/userborn-import-legacy/src/main.rs     | 53 +++++++++++++++++++
 2 files changed, 73 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/userborn-migration.nix b/nixos/tests/userborn-migration.nix
index e4071b8608da..af41e561f33a 100644
--- a/nixos/tests/userborn-migration.nix
+++ b/nixos/tests/userborn-migration.nix
@@ -1,8 +1,9 @@
 { lib, ... }:
 
 # Verifies that switching from update-users-groups.pl to userborn honours
-# /var/lib/nixos/{uid,gid}-map and declarative-{users,groups}, so removed
-# users keep their ids reserved and are not reassigned.
+# /var/lib/nixos/{uid,gid}-map, auto-subuid-map and declarative-{users,groups},
+# so removed users keep their ids reserved and are not reassigned, and
+# subordinate id allocations survive the migration.
 
 {
   name = "userborn-migration";
@@ -17,6 +18,7 @@
     users.users = {
       survivor = {
         isNormalUser = true;
+        autoSubUidGidRange = true;
       };
       ghost = {
         isNormalUser = true;
@@ -79,6 +81,10 @@
           t.assertEqual(uid_map["ghost"], ghost_uid)
           t.assertEqual(uid_map["survivor"], survivor_uid)
 
+          survivor_subuid = machine.succeed("grep '^survivor:' /etc/subuid").strip()
+          auto_subuid_map = json.loads(machine.succeed("cat /var/lib/nixos/auto-subuid-map"))
+          t.assertEqual(auto_subuid_map["survivor"], int(survivor_subuid.split(":")[1]))
+
       with subtest("perl: remove ghost"):
           switch("base-ghost-removed")
           machine.fail("getent passwd ghost")
@@ -113,6 +119,18 @@
               "journalctl -u userborn-import-legacy.service --grep 'synthesised.*previous-userborn.json'"
           )
 
+      with subtest("userborn: subid allocations survive the migration"):
+          t.assertEqual(
+              machine.succeed("grep '^survivor:' /etc/subuid").strip(),
+              survivor_subuid,
+              "survivor's subuid range changed across migration",
+          )
+          t.assertEqual(
+              machine.succeed("grep '^survivor:' /etc/subgid").strip(),
+              survivor_subuid,
+              "survivor's subgid range changed across migration",
+          )
+
       with subtest("userborn: no uid collision for new user"):
           intruder_uid = uid("intruder")
           t.assertNotEqual(
diff --git a/pkgs/by-name/us/userborn-import-legacy/src/main.rs b/pkgs/by-name/us/userborn-import-legacy/src/main.rs
index a32af3103395..b06cda770c14 100644
--- a/pkgs/by-name/us/userborn-import-legacy/src/main.rs
+++ b/pkgs/by-name/us/userborn-import-legacy/src/main.rs
@@ -85,6 +85,7 @@ fn run() -> Result<()> {
     create_dir_recursive(&args.directory, 0o755)?;
 
     import_ids(&args)?;
+    import_subids(&args)?;
 
     // Creating userborn's state directory marks the import as done. Only
     // create it after a successful import so failed runs are retried on
@@ -281,6 +282,45 @@ fn import_ids(args: &Args) -> Result<()> {
     Ok(())
 }
 
+/// Seed sub{u,g}id from `/var/lib/nixos/auto-subuid-map`, so ranges
+/// allocated by the perl script are reused instead of reallocated.
+fn import_subids(args: &Args) -> Result<()> {
+    let auto_map = load_id_map(&Path::new(LEGACY).join("auto-subuid-map"))?;
+    if auto_map.is_empty() {
+        return Ok(());
+    }
+
+    for fname in ["subuid", "subgid"] {
+        seed_subid_file(&args.directory.join(fname), &auto_map)?;
+    }
+
+    Ok(())
+}
+
+/// Append an auto-style range for every name in `auto_map` that has no
+/// entry in `path` yet.
+fn seed_subid_file(path: &Path, auto_map: &BTreeMap<String, u32>) -> Result<()> {
+    touch(path, 0o644)?;
+
+    let text = fs::read_to_string(path).with_context(|| format!("reading {}", path.display()))?;
+    let seen: HashSet<&str> = text
+        .lines()
+        .filter_map(|line| line.split(':').next())
+        .filter(|name| !name.is_empty())
+        .collect();
+
+    let mut new_lines = Vec::new();
+    for (name, &start) in auto_map {
+        if seen.contains(name.as_str()) {
+            continue;
+        }
+        let line = format!("{name}:{start}:65536");
+        info(&format!("seeding {}: {line}", path.display()));
+        new_lines.push(line);
+    }
+    append_lines(path, &new_lines)
+}
+
 /// Populate `previous-userborn.json` from `declarative-{users,groups}`.
 ///
 /// Under `mutableUsers`, userborn diffs the current config against the
@@ -376,6 +416,19 @@ mod tests {
         );
     }
 
+    #[test]
+    fn seed_subid_skips_existing_names() {
+        let dir = tempdir();
+        let p = dir.join("subuid");
+        fs::write(&p, "carol:100000:65536\n").unwrap();
+        let map = BTreeMap::from([("carol".into(), 424242), ("dave".into(), 165536)]);
+        seed_subid_file(&p, &map).unwrap();
+        assert_eq!(
+            fs::read_to_string(&p).unwrap(),
+            "carol:100000:65536\ndave:165536:65536\n"
+        );
+    }
+
     #[test]
     fn id_map_missing_is_empty() {
         let dir = tempdir();
