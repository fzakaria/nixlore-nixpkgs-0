From: "djmaxus" <44438314+djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] mpm-unwrapped: fix `meta` attribute placement
Date: Thu, 02 Apr 2026 22:25:49 +0000
Message-ID: <506150.patch.3f2b5c89b0f9@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150/commits/3f2b5c89b0f927fbf7a21cc85f1d7eee49239627
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpm-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpm-unwrapped/package.nix b/pkgs/by-name/mp/mpm-unwrapped/package.nix
index ae6907697011..d3f4af81e6d0 100644
--- a/pkgs/by-name/mp/mpm-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpm-unwrapped/package.nix
@@ -45,6 +45,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   doInstallCheck = stdenvNoCC.hostPlatform.isDarwin;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "MATLAB Package Manager";
     homepage = "https://www.mathworks.com/products/mpm.html";
@@ -54,7 +57,4 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "mpm";
   };
-
-  strictDeps = true;
-  __structuredAttrs = true;
 })
