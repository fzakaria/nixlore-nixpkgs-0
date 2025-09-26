From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] switch-to-configuration-ng: add X-IgnoreStartFailure Unit option
Date: Fri, 26 Sep 2025 09:58:47 +0000
Message-ID: <446295.patch.224ec7bec527@nixpkgs.nixlore.dev>
In-Reply-To: <446295@nixpkgs.nixlore.dev>
References: <446295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446295/commits/224ec7bec527a5a4cf2782d5dc874cbec4de5da6
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #446285
---
 .../development/unit-handling.section.md      |  8 +++++
 nixos/doc/manual/redirects.json               |  3 ++
 nixos/tests/switch-test.nix                   | 33 +++++++++++++++++++
 .../src/src/main.rs                           | 22 +++++++++++--
 4 files changed, 64 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/development/unit-handling.section.md b/nixos/doc/manual/development/unit-handling.section.md
index 709a55f934d6..c7f0c16b201e 100644
--- a/nixos/doc/manual/development/unit-handling.section.md
+++ b/nixos/doc/manual/development/unit-handling.section.md
@@ -69,6 +69,14 @@ checks:
     **start**ed, leaving socket activation to start the service when
     it's needed.
 
+## Unit failure handling {#sec-unit-failure-handling}
+
+When units fail to start during a configuration switch, the system will
+normally set the exit code to 4 to indicate failure. However, units can
+opt out of this behavior by setting `X-IgnoreStartFailure` to `true` in
+their `[Unit]` section. When this option is set, unit start failures will
+not cause the overall configuration switch to fail.
+
 ## Sysinit reactivation {#sec-sysinit-reactivation}
 
 [`sysinit.target`](https://www.freedesktop.org/software/systemd/man/latest/systemd.special.html#sysinit.target)
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 297956be881b..eca0a0a6b36d 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1903,6 +1903,9 @@
   "sec-switching-systems": [
     "index.html#sec-switching-systems"
   ],
+  "sec-unit-failure-handling": [
+    "index.html#sec-unit-failure-handling"
+  ],
   "sec-unit-handling": [
     "index.html#sec-unit-handling"
   ],
diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index 545cbe25f167..488485003668 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -156,6 +156,11 @@ in
             systemd.services.test.serviceConfig.ExecStart = lib.mkForce "${pkgs.coreutils}/bin/false";
           };
 
+          simpleServiceFailingIgnoreFailure.configuration = {
+            imports = [ simpleServiceFailing.configuration ];
+            systemd.services.test.unitConfig."X-IgnoreStartFailure" = true;
+          };
+
           autorestartService.configuration = {
             # A service that immediately goes into restarting (but without failing)
             systemd.services.autorestart = {
@@ -176,6 +181,11 @@ in
             };
           };
 
+          autorestartServiceFailingIgnoreFailure.configuration = {
+            imports = [ autorestartServiceFailing.configuration ];
+            systemd.services.autorestart.unitConfig."X-IgnoreStartFailure" = true;
+          };
+
           simpleServiceWithExtraSection.configuration = {
             imports = [ simpleServiceNostop.configuration ];
             systemd.packages = [
@@ -1039,6 +1049,18 @@ in
           assert_contains(out, "warning: the following units failed: test.service\n")
           assert_contains(out, "Main PID:")  # output of systemctl
 
+          # A unit that is configured to ignore failure does not cause the switch to fail
+          switch_to_specialisation("${machine}", "simpleServiceModified")
+          out = switch_to_specialisation("${machine}", "simpleServiceFailingIgnoreFailure")
+          assert_contains(out, "stopping the following units: test.service\n")
+          assert_lacks(out, "NOT restarting the following changed units:")
+          assert_lacks(out, "reloading the following units:")
+          assert_lacks(out, "\nrestarting the following units:")
+          assert_contains(out, "\nstarting the following units: test.service\n")
+          assert_lacks(out, "the following new units were started:")
+          assert_contains(out, "warning: the following units failed: test.service\n")
+          assert_contains(out, "Main PID:")  # output of systemctl
+
           # A unit that gets into autorestart without failing is not treated as failed
           out = switch_to_specialisation("${machine}", "autorestartService")
           assert_lacks(out, "stopping the following units:")
@@ -1070,6 +1092,17 @@ in
           assert_contains(out, "warning: the following units failed: autorestart.service\n")
           assert_contains(out, "Main PID:")  # output of systemctl
 
+          # If systemd thinks the unit has failed and is in autorestart but we ignore failure, then the switch should succeed
+          out = switch_to_specialisation("${machine}", "autorestartServiceFailingIgnoreFailure")
+          assert_contains(out, "stopping the following units: autorestart.service\n")
+          assert_lacks(out, "NOT restarting the following changed units:")
+          assert_lacks(out, "reloading the following units:")
+          assert_lacks(out, "\nrestarting the following units:")
+          assert_contains(out, "\nstarting the following units: autorestart.service\n")
+          assert_lacks(out, "the following new units were started:")
+          assert_contains(out, "warning: the following units failed: autorestart.service\n")
+          assert_contains(out, "Main PID:")  # output of systemctl
+
       with subtest("unit file parser"):
           # Switch to a well-known state
           switch_to_specialisation("${machine}", "simpleServiceNostop")
diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
index 4e84e8d1ae09..e416734edaa0 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
@@ -408,6 +408,16 @@ fn parse_systemd_bool(
     }
 }
 
+fn parse_ignore_start_failure(unit_file: &Path) -> Result<bool> {
+    // If the unit file doesn't exist, it's not a unit that we're managing
+    if !unit_file.exists() {
+        return Ok(false);
+    }
+
+    let unit_info = parse_unit(unit_file, unit_file)?;
+    Ok(parse_systemd_bool(Some(&unit_info), "Unit", "X-IgnoreStartFailure", false))
+}
+
 #[derive(Debug, PartialEq)]
 enum UnitComparison {
     Equal,
@@ -1940,6 +1950,9 @@ won't take effect until you reboot the system.
         match result.as_str() {
             "timeout" | "failed" | "dependency" => {
                 eprintln!("Failed to {job} {unit}");
+                if result == "failed" && parse_ignore_start_failure(&toplevel.join("etc/systemd/system").join(unit))? {
+                    continue;
+                }
                 exit_code = 4;
             }
             _ => {}
@@ -2032,11 +2045,16 @@ won't take effect until you reboot the system.
             .arg("status")
             .arg("--no-pager")
             .arg("--full")
-            .args(failed_units)
+            .args(&failed_units)
             .spawn()
             .map(|mut child| child.wait());
 
-        exit_code = 4;
+        for unit in failed_units {
+            if !parse_ignore_start_failure(&toplevel.join("etc/systemd/system").join(unit))? {
+                exit_code = 4;
+                break;
+            }
+        }
     }
 
     if exit_code == 0 {
