From: "Nuno David" <ndavidq0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agevault: 1.1.2 -> 1.2.0
Date: Sun, 11 Oct 2026 23:35:59 +0000
Message-ID: <573012.patch.7f24dc958392@nixpkgs.nixlore.dev>
In-Reply-To: <573012@nixpkgs.nixlore.dev>
References: <573012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573012/commits/7f24dc958392f8adaa85ad9840b9a95c346ca6b4
X-GitHub-Login: ndavd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agevault/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ag/agevault/package.nix b/pkgs/by-name/ag/agevault/package.nix
index 56dd08d45e38..b35585db7a27 100644
--- a/pkgs/by-name/ag/agevault/package.nix
+++ b/pkgs/by-name/ag/agevault/package.nix
@@ -2,21 +2,28 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
   versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "agevault";
-  version = "1.1.2";
+  version = "1.2.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ndavd";
     repo = "agevault";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Uc4g1dBGIIXciTbZRi7ADfQGiGNe0447kZ+unY1L+w8=";
+    hash = "sha256-lcOrHvRPM+qC5fyXNttvfkooSDcggHg38AuNdewanWE=";
   };
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  preInstall = ''
+    installManPage doc/*.1
+  '';
+
   vendorHash = "sha256-yt4K+EcoZMJ36E5qolZdbDoeWp1WhVzppVx6nDrFq2s=";
   doInstallCheck = true;
   nativeInstallCheckInputs = [
