From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash-completion: enable structuredAttrs, add testMetaPkgConfig
Date: Mon, 16 Nov 2026 16:14:03 +0000
Message-ID: <589079.patch.3a4c896a1246@nixpkgs.nixlore.dev>
In-Reply-To: <589079@nixpkgs.nixlore.dev>
References: <589079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589079/commits/3a4c896a1246fbf5157952ec6435130e4379d26d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bash-completion/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ba/bash-completion/package.nix b/pkgs/by-name/ba/bash-completion/package.nix
index 306014c22dde..c737674f2baa 100644
--- a/pkgs/by-name/ba/bash-completion/package.nix
+++ b/pkgs/by-name/ba/bash-completion/package.nix
@@ -7,6 +7,7 @@
   ps,
   python3Packages,
   bashInteractive,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -72,11 +73,16 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i -e 's/readlink -f/readlink/g' bash_completion completions/*
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/scop/bash-completion";
     description = "Programmable completion for the bash shell";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ philiptaron ];
+    pkgConfigModules = [ "bash-completion" ];
   };
 })
