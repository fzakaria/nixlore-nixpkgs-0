From: "Rohit Singh" <Rohit1.Singh@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] barman: 3.14.1 -> 3.15.0
Date: Wed, 28 Jan 2026 05:34:03 +0000
Message-ID: <484630.patch.e0a5be4fc98d@nixpkgs.nixlore.dev>
In-Reply-To: <484630@nixpkgs.nixlore.dev>
References: <484630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484630/commits/e0a5be4fc98da4502dcd585ad73f7f00910b41ac
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/barman/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ba/barman/package.nix b/pkgs/by-name/ba/barman/package.nix
index 2f9c8bf33ad8..427483bf32bf 100644
--- a/pkgs/by-name/ba/barman/package.nix
+++ b/pkgs/by-name/ba/barman/package.nix
@@ -12,23 +12,18 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "barman";
-  version = "3.14.1";
+  version = "3.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "EnterpriseDB";
     repo = "barman";
     tag = "release/${finalAttrs.version}";
-    hash = "sha256-Z3+PgUJcyG/M05hMmIhRr3HttzHUDx7BGIs44LA/qE4=";
+    hash = "sha256-n7XKkbhAhgQDFW4qOLVxcqohqmuL9Y83/CkenvyYIvE=";
   };
 
   patches = [
     ./unwrap-subprocess.patch
-    # fix building with Python 3.13
-    (fetchpatch2 {
-      url = "https://github.com/EnterpriseDB/barman/commit/931f997f1d73bbe360abbca737bea9ae93172989.patch?full_index=1";
-      hash = "sha256-0aqyjsEabxLf4dpC4DeepmypAl7QfCedh7vy98iVifU=";
-    })
   ];
 
   # https://github.com/EnterpriseDB/barman/blob/release/3.14.1/barman/encryption.py#L214
@@ -70,6 +65,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # Assertion error
     "test_help_output"
     "test_exits_on_unsupported_target"
+    # Requires /dev/sdf to be mounted
+    "test_resolve_mounted_volume_failure"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # FsOperationFailed
