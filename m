From: "Andrew Prokhorenkov" <andrew.prokhorenkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: 0.166.0 -> 0.167.0
Date: Fri, 06 Nov 2026 05:01:34 +0000
Message-ID: <583868.patch.4eb9a1b3a579@nixpkgs.nixlore.dev>
In-Reply-To: <583868@nixpkgs.nixlore.dev>
References: <583868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583868/commits/4eb9a1b3a579597b7d247338aa3c2eee329458cb
X-GitHub-Login: m0nhawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/nix-package-layout.patch   | 5 +++--
 pkgs/by-name/co/codex/no-daemon_auto_start.patch | 4 ++--
 pkgs/by-name/co/codex/package.nix                | 8 ++++----
 3 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/co/codex/nix-package-layout.patch b/pkgs/by-name/co/codex/nix-package-layout.patch
index 486464dac63a..48cf96851f78 100644
--- a/pkgs/by-name/co/codex/nix-package-layout.patch
+++ b/pkgs/by-name/co/codex/nix-package-layout.patch
@@ -2,20 +2,21 @@ diff --git a/app-server-daemon/src/backend/pid.rs b/app-server-daemon/src/backen
 index 22e34d9..298c989 100644
 --- a/app-server-daemon/src/backend/pid.rs
 +++ b/app-server-daemon/src/backend/pid.rs
-@@ -732,7 +732,7 @@ async fn read_process_start_time(pid: u32) -> Result<String> {
+@@ -816,8 +816,8 @@ async fn read_process_start_time(pid: u32) -> Result<String> {
 
  #[cfg(unix)]
  async fn read_process_details(pid: u32) -> Result<(String, String)> {
 -    let output = Command::new("ps")
 +    let output = Command::new("@ps@")
          .args(["-p", &pid.to_string(), "-o", "stat=", "-o", "lstart="])
+         .kill_on_drop(true)
          .output()
          .await
 diff --git a/app-server-daemon/src/prepare_install.rs b/app-server-daemon/src/prepare_install.rs
 index 290ceae..2c3c966 100644
 --- a/app-server-daemon/src/prepare_install.rs
 +++ b/app-server-daemon/src/prepare_install.rs
-@@ -373,8 +373,11 @@ fn package_tree(root: &Path, destination: Option<&Path>) -> Result<String> {
+@@ -444,8 +444,11 @@ fn package_tree(root: &Path, destination: Option<&Path>) -> Result<String> {
          {
              continue;
          }
diff --git a/pkgs/by-name/co/codex/no-daemon_auto_start.patch b/pkgs/by-name/co/codex/no-daemon_auto_start.patch
index e20b8056a9ff..ce0871a83f8e 100644
--- a/pkgs/by-name/co/codex/no-daemon_auto_start.patch
+++ b/pkgs/by-name/co/codex/no-daemon_auto_start.patch
@@ -1,6 +1,6 @@
 --- a/features/src/lib.rs
 +++ b/features/src/lib.rs
-@@ -1055,7 +1055,7 @@
+@@ -1100,7 +1100,7 @@
          id: Feature::DaemonAutoStart,
          key: "daemon_auto_start",
          stage: Stage::Stable,
@@ -8,4 +8,4 @@
 +        default_enabled: false,
      },
      FeatureSpec {
-         id: Feature::AppServerWebSocketCompression,
+         id: Feature::TuiMultiBackend,
diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 87d8da6926e2..827e3dcdb4b0 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -68,21 +68,21 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.166.0";
+  version = "0.167.0";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     rev = finalAttrs.buildCommit;
-    hash = "sha256-4zxnVT9PxIj0+ULQ4LSA46GmvfyNTueZ+BsQ2SZwk1I=";
+    hash = "sha256-9BVM0mUQ+F9QpqvnG+7x4ZXYaNTclcGLtF5DzEU5Zzg=";
   };
 
   # Matching client/helper stamps; build_id() requires a full commit SHA.
-  buildCommit = "6ff1e1ca3b30fc8b914720681fcf5fe62e95f856";
+  buildCommit = "086ccc833bc9cf01024ad2dd6af7dbd421b6bf9a";
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
 
-  cargoHash = "sha256-3CHn33C1SSX+W0juZik3r8CVoYGoyNlk5mDICwVEcbY=";
+  cargoHash = "sha256-Dqo9nMfbkTcyT+S79U2JdXpnxwrN0fQjjMlG055jvJE=";
   # Disable bundled Opus so OPUS_LIB_DIR selects nixpkgs' libopus.
   cargoDeps =
     (rustPlatform.fetchCargoVendor {
