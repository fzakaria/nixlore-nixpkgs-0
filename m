From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doxx: 0-unstable-2025-08-18 -> 0.1.2
Date: Tue, 28 Oct 2025 20:15:08 +0000
Message-ID: <456564.patch.94f725f96691@nixpkgs.nixlore.dev>
In-Reply-To: <456564@nixpkgs.nixlore.dev>
References: <456564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456564/commits/94f725f96691bfe64c7efe7ce1649c0ecd8273c3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doxx/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/do/doxx/package.nix b/pkgs/by-name/do/doxx/package.nix
index d9d25fa6824f..077635e91724 100644
--- a/pkgs/by-name/do/doxx/package.nix
+++ b/pkgs/by-name/do/doxx/package.nix
@@ -2,26 +2,33 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "doxx";
-  version = "0-unstable-2025-08-18";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "bgreenwell";
     repo = "doxx";
-    rev = "5c957470de1fa937cf96cd847286e2d3ee37cbee";
-    hash = "sha256-ZCvb8FnGdpzEDqYCIFjg+hiO3OZNnZ2+dSDVLx+crTU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-V0pBeh9u6iNt6hS1MpUau6nYBdfn9bELhR0GAMqTRmc=";
   };
 
-  cargoHash = "sha256-1i+IAQc55HYrqJm3Hx0frphSQp7jYGa6i0eOvHVMdCI=";
+  cargoHash = "sha256-WsV6IGKO3mwAXtqXHu+CP1dQ/tw1jsuZlfSZx4L2WIM=";
+
+  # https://github.com/bgreenwell/doxx/issues/65
+  checkFlags = [ "--skip=terminal_image::tests::test_renderer_creation" ];
 
   postInstall = ''
     rm $out/bin/generate_test_docs
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -34,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       capabilities.
     '';
     homepage = "https://github.com/bgreenwell/doxx";
-    changelog = "https://github.com/bgreenwell/doxx/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/bgreenwell/doxx/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yiyu ];
     mainProgram = "doxx";
