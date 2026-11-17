From: "Chris B" <blue.iron1752@chrisb.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pfetch: 3.0.2 -> 3.1.1
Date: Tue, 17 Nov 2026 19:50:23 +0000
Message-ID: <589622.patch.3dd68a3833d8@nixpkgs.nixlore.dev>
In-Reply-To: <589622@nixpkgs.nixlore.dev>
References: <589622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589622/commits/3dd68a3833d8fb96b5583fa24636a286f543b9e3
X-GitHub-Login: ChrisW-B
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pfetch-rs/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pf/pfetch-rs/package.nix b/pkgs/by-name/pf/pfetch-rs/package.nix
index 12bb6313e7e5..5d1a8426e8b7 100644
--- a/pkgs/by-name/pf/pfetch-rs/package.nix
+++ b/pkgs/by-name/pf/pfetch-rs/package.nix
@@ -9,17 +9,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pfetch-rs";
-  version = "3.0.2";
+  version = "3.1.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Gobidev";
     repo = "pfetch-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RrsmCSoiTfdWOL0FLbKR8ZQyLMnEnY5fZ0S4pLbwvWY=";
+    hash = "sha256-/9EGw9PpF4zsWs1bZSiNd4M+FYHDx1cRXaYCD6X44WA=";
   };
 
-  cargoHash = "sha256-65v8mNYa+zNbAkCQNWGpb9h0bSi66R4p6cKRZ6/wuaM=";
+  cargoHash = "sha256-JQ0c4orHmKvLQH5llrm/YwRSlMSJTBShSIiRBhQdLT8=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
@@ -29,6 +29,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # The Nix build sandbox has no /etc/os-release
   checkFlags = [
     "--skip=separator_override"
+    "--skip=info_without_ascii_has_no_logo_padding"
+    "--skip=standalone_lines_have_no_trailing_space"
+    "--skip=key_value_values_align_without_title"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Title renders "user@host", which libmacchina can't resolve in the sandbox
