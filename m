From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tldx: modernize
Date: Tue, 18 Aug 2026 22:58:21 +0000
Message-ID: <554103.patch.836109ca046e@nixpkgs.nixlore.dev>
In-Reply-To: <554103@nixpkgs.nixlore.dev>
References: <554103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554103/commits/836109ca046e58906beed05ed7d5487b0b11f07b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tldx/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/tl/tldx/package.nix b/pkgs/by-name/tl/tldx/package.nix
index 998860c6b84a..0ce040ff215f 100644
--- a/pkgs/by-name/tl/tldx/package.nix
+++ b/pkgs/by-name/tl/tldx/package.nix
@@ -21,23 +21,21 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
-    "-X github.com/brandonyoungdev/tldx/cmd.Version=${finalAttrs.version}"
+    "-X=github.com/brandonyoungdev/tldx/cmd.Version=${finalAttrs.version}"
   ];
 
   passthru.updateScript = nix-update-script { };
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   doInstallCheck = true;
 
   meta = {
-    license = lib.licenses.asl20;
-    mainProgram = "tldx";
     description = "Domain availability research tool";
     homepage = "https://github.com/brandonyoungdev/tldx";
-    changelog = "https://github.com/brandonyoungdev/tldx/blob/main/CHANGELOG.md";
+    changelog = "https://github.com/brandonyoungdev/tldx/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ sylonin ];
+    mainProgram = "tldx";
   };
 })
