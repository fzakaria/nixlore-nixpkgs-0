From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raffi: 0.21.0 -> 0.25.0
Date: Tue, 20 Oct 2026 09:31:13 +0000
Message-ID: <576312.patch.4baaa22b10a7@nixpkgs.nixlore.dev>
In-Reply-To: <576312@nixpkgs.nixlore.dev>
References: <576312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576312/commits/4baaa22b10a73c966fd25b6e97f05c03d1188808
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Vincent Demeester <vincent@sbr.pm>
---
 pkgs/by-name/ra/raffi/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/raffi/package.nix b/pkgs/by-name/ra/raffi/package.nix
index 824ca153be96..c08f6a113401 100644
--- a/pkgs/by-name/ra/raffi/package.nix
+++ b/pkgs/by-name/ra/raffi/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "raffi";
-  version = "0.21.0";
+  version = "0.25.0";
 
   src = fetchFromGitHub {
     owner = "chmouel";
     repo = "raffi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Vi+NbRRknyzbHVAeGrVyYrwCS+orY7A3Ya6/rrexhCE=";
+    hash = "sha256-QqUDIf7mUdhyhEZRVdm7L0ktqi49KATHv/2fwotoelc=";
   };
 
-  cargoHash = "sha256-ApyblqfR+hmIYKoSaxhL56V7ulfnTm27rOAmhu4qXug=";
+  cargoHash = "sha256-skCVhLmPY33vwZB+cYOJQfhq7JcF7o4X1qRq4G5HqOg=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
@@ -46,6 +46,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     export PATH="$TMPDIR/fake-bin:$PATH"
   '';
 
+  checkFlags = [
+    # These upstream tests replace PATH with /usr/bin:/bin, where `env` is
+    # unavailable in the Nix sandbox; keep the rest of the release test suite.
+    "--skip=tests::test_print_only_binary_shadowing_builtin_runs_external_program"
+    "--skip=tests::test_print_only_binary_shadowing_shell_specific_builtin_runs_external_program"
+    "--skip=tests::test_print_only_binary_shadowed_by_shell_function_runs_external_program"
+    "--skip=tests::test_print_only_script_interpreter_shadowing_builtin_runs_external_program"
+  ];
+
   postFixup = ''
     wrapProgram $out/bin/raffi \
       --prefix PATH : ${lib.makeBinPath ([ fuzzel ] ++ additionalPrograms)} \
