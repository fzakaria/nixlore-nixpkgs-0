From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weaver: 0.23.0 -> 0.25.0
Date: Mon, 20 Jul 2026 07:38:38 +0000
Message-ID: <543745.patch.c278ccad9fab@nixpkgs.nixlore.dev>
In-Reply-To: <543745@nixpkgs.nixlore.dev>
References: <543745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543745/commits/c278ccad9fab56afc170150694659a1acc88c455
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weaver/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/weaver/package.nix b/pkgs/by-name/we/weaver/package.nix
index 5b73ae64edad..5ebe53de3f0c 100644
--- a/pkgs/by-name/we/weaver/package.nix
+++ b/pkgs/by-name/we/weaver/package.nix
@@ -19,23 +19,23 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "weaver";
-  version = "0.23.0";
+  version = "0.25.0";
 
   src = fetchFromGitHub {
     owner = "open-telemetry";
     repo = "weaver";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tq88qWrm243Go64LpH7kU89ryq2xm9nkIJI+ZeQU7IU=";
+    hash = "sha256-nzj195qaFoz4oSYl3LgkmaNee3ouH7pgAWb7rTVtiZs=";
   };
 
-  cargoHash = "sha256-Qxx+BrioVBX5Yy6YVJAnYdNEZVqiZUJTnWNgc74sI44=";
+  cargoHash = "sha256-6w9/yypMFNLGFXIrcUvbYNk6KRZMdiq8pIjH1rz+i4k=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     sourceRoot = "${finalAttrs.src.name}/ui";
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-9ifyIKFQiWKM0hzToibU4zuA64PmznqtpFWILFsFvGQ=";
+    hash = "sha256-MxSZAqeM452Y6HjeApIaxTPg0fvl8LbMvILbbTQeb7A=";
   };
   pnpmRoot = "ui";
 
@@ -64,6 +64,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   checkFlags = [
     # Skip tests requiring network
     "--skip=test_cli_interface"
+    "--skip=fail_on_default_is_violation"
+    "--skip=fail_on_improvement_exits_one_for_violation_input"
+    "--skip=fail_on_information_exits_one_for_violation_input"
+    "--skip=fail_on_invalid_value_is_rejected"
+    "--skip=fail_on_none_exits_zero"
+    "--skip=fail_on_violation_exits_one"
+    "--skip=no_stats_with_none_threshold_is_silent_and_exits_zero"
+    "--skip=no_stats_with_violation_threshold_warns_and_exits_zero"
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
