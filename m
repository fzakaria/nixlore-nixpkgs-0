From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] buildFHSEnv: skip other fhsenvs for includeClosures
Date: Sun, 27 Jul 2025 10:33:28 +0000
Message-ID: <428815.patch.246199e41161@nixpkgs.nixlore.dev>
In-Reply-To: <428815@nixpkgs.nixlore.dev>
References: <428815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428815/commits/246199e41161f534cfcc558f7f0cde92633bb121
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rootfs-builder/src/main.rs                    | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
index 4aebfe276520..bb323e71bd55 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/rootfs-builder/src/main.rs
@@ -43,6 +43,8 @@ struct PriorityKey {
     root_index: usize,
 }
 
+const FHSENV_MARKER_FILE: &str = "nix-support/is-fhsenv";
+
 fn build_reference_map(refs: Vec<RefGraphNode>) -> HashMap<PathBuf, Vec<PathBuf>> {
     refs.into_iter()
         .map(|mut gn| {
@@ -119,6 +121,11 @@ fn collect_candidate_paths(
     let mut candidates: HashMap<_, Vec<_>> = HashMap::new();
 
     for (path, priority) in paths {
+        if path.join(FHSENV_MARKER_FILE).exists() {
+            // is another fhsenv, skip it
+            continue;
+        }
+
         for entry in WalkDir::new(&path).follow_links(true) {
             let entry: PathBuf = match entry {
                 Ok(ent) => {
@@ -264,6 +271,14 @@ fn build_env(out: &Path, plan: HashMap<PathBuf, PathBuf>) -> anyhow::Result<()>
             .with_context(|| format!("When symlinking {src:?} to {full_dest:?}"))?;
     }
 
+    let marker = out.join(FHSENV_MARKER_FILE);
+    fs::create_dir_all(
+        marker
+            .parent()
+            .ok_or(anyhow!("marker file is in root, this should never happen"))?,
+    )?;
+    fs::write(marker, [])?;
+
     Ok(())
 }
 
