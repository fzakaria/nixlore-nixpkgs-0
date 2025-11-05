From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rustPlatform.cargoAuditHook: init
Date: Wed, 05 Nov 2025 17:19:14 +0000
Message-ID: <458881.patch.815d4e1f457e@nixpkgs.nixlore.dev>
In-Reply-To: <458881@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881/commits/815d4e1f457eea593129f5e8826926dd21ca1708
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/hooks/cargo-audit-hook.sh            | 50 +++++++++++++++++++
 pkgs/build-support/rust/hooks/default.nix     | 20 +++++++-
 2 files changed, 68 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/build-support/rust/hooks/cargo-audit-hook.sh

diff --git a/pkgs/build-support/rust/hooks/cargo-audit-hook.sh b/pkgs/build-support/rust/hooks/cargo-audit-hook.sh
new file mode 100644
index 000000000000..0b238a3115a7
--- /dev/null
+++ b/pkgs/build-support/rust/hooks/cargo-audit-hook.sh
@@ -0,0 +1,50 @@
+
+cargoAuditHook() {
+    echo "Executing cargoAuditHook"
+
+    local -a dirsArray
+    concatTo dirsArray "$(getAllOutputNames)"
+
+    # Get all the files created with cargo-auditable
+    local -a auditableFiles
+    mapfile -d $'\0' auditableFiles < <(grep --null -rl "AUDITABLE_VERSION_INFO" "${dirsArray[@]}" )
+    nixDebugLog "cargo-auditable files:"
+    nixDebugLog "${auditableFiles[*]}"
+
+    local auditArgs=(
+      # If someone has an old checkout don't complain
+      "--stale"
+      # Don't try to fetch an updated database
+      "--no-fetch"
+      # Only look at the OS and CPU arch we are building for
+      "--target-os" "@os@"
+      "--target-arch" "@arch@"
+      # Use the Nixpkgs database
+      "--db" "@auditDatabase@"
+      # Ignore yanked because we cannot look that up in the sandbox
+      "--ignore" "yanked"
+      "bin"
+    )
+
+    if (( ${#auditableFiles[@]} == 0 )); then
+      # If there's nothing to audit, don't do anything.
+      return
+    fi
+
+    local json human
+    # Only audit one executable per cargo lock file since cargo-audit doesn't know what was used
+    # where
+    json="$(cargo audit --json "${auditArgs[@]}" "${auditableFiles[0]}" 2> /dev/null || true)"
+    human="$(cargo audit "${auditArgs[@]}" "${auditableFiles[0]}" 2> /dev/null || true)"
+
+    echo "cargo-audit report of $pname"
+    echo "note that there may be false-positives."
+    nixDebugLog "$(echo "$json" | jq -c)"
+    echo "$human"
+
+    echo "Finished cargoAuditHook"
+}
+
+if [[ ! -v runCargoAudit ]]; then
+  postFixupHooks+=(cargoAuditHook)
+fi
diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index d57f1b09c40a..decd0a3238aa 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -2,6 +2,7 @@
   cargo-nextest,
   clang,
   diffutils,
+  rust-advisory-db,
   lib,
   makeSetupHook,
   rust,
@@ -16,7 +17,19 @@
   tests,
   pkgsCross,
 }:
-{
+lib.fix (self: {
+  cargoAuditHook = makeSetupHook {
+    name = "cargo-audit-hook.sh";
+    substitutions = {
+      inherit (stdenv.targetPlatform.rust.platform) arch os;
+      auditDatabase = rust-advisory-db;
+    };
+    propagatedBuildInputs = [
+      pkgsHostTarget.cargo-audit
+      pkgsHostTarget.jq
+    ];
+  } ./cargo-audit-hook.sh;
+
   cargoBuildHook = makeSetupHook {
     name = "cargo-build-hook.sh";
     substitutions = {
@@ -24,6 +37,9 @@
       inherit (rust.envVars) setEnv;
 
     };
+    propagatedBuildInputs = [
+      self.cargoAuditHook
+    ];
     passthru.tests = {
       test = tests.rust-hooks.cargoBuildHook;
       ${if stdenv.hostPlatform.isLinux then "testCross" else null} =
@@ -135,4 +151,4 @@
     };
     meta.license = lib.licenses.mit;
   } ./rust-bindgen-hook.sh;
-}
+})
