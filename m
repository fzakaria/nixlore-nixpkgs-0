From: "yuannan" <brandon@emergence.ltd>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supabase: 2.111.0 -> 2.122.0
Date: Thu, 20 Aug 2026 13:14:13 +0000
Message-ID: <554696.patch.1787b1faeb02@nixpkgs.nixlore.dev>
In-Reply-To: <554696@nixpkgs.nixlore.dev>
References: <554696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554696/commits/1787b1faeb0289689e24ce7e4921b06a5e288b3f
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supabase-cli/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/supabase-cli/package.nix b/pkgs/by-name/su/supabase-cli/package.nix
index 9cf8e6b76ef4..6a7364f2fff8 100644
--- a/pkgs/by-name/su/supabase-cli/package.nix
+++ b/pkgs/by-name/su/supabase-cli/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "supabase-cli";
-  version = "2.111.0";
+  version = "2.122.0";
 
   __structuredAttrs = true;
 
@@ -17,13 +17,13 @@ buildGoModule (finalAttrs: {
     owner = "supabase";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uZXSlrzNtX7pdT4ppWKQ8rddiD6TPMTi9nBUWtUH5mM=";
+    hash = "sha256-lJZvgvoqwoWBDD0HyFR/Qmx9D2DKVHTF69YnhIUHsPQ=";
   };
 
   # Supabase is in the process of porting the CLI to TS, for now we continue with the Go cli.
   sourceRoot = "${finalAttrs.src.name}/apps/cli-go";
 
-  vendorHash = "sha256-CkDH+8SsReL8+XtCPW0M2Ohd2HJJgOLzCU0TdZhTqmI=";
+  vendorHash = "sha256-quUmyr0zzBnJeJLQH1MkPvgUP3EpfZSNo1w5/WPeN7U=";
 
   ldflags = [
     "-s"
@@ -36,6 +36,12 @@ buildGoModule (finalAttrs: {
 
   doCheck = false; # Root Go package does not have any tests.
 
+  postPatch = ''
+    substituteInPlace cmd/root.go \
+      --replace-fail 'rootCmd.CompletionOptions.DisableDefaultCmd = true' \
+                     'rootCmd.CompletionOptions.DisableDefaultCmd = false'
+  '';
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
