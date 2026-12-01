From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expat: add cmakeConfigModules/hasCmakeConfigModules
Date: Tue, 01 Dec 2026 10:48:30 +0000
Message-ID: <596055.patch.a576fc3b3ae8@nixpkgs.nixlore.dev>
In-Reply-To: <596055@nixpkgs.nixlore.dev>
References: <596055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596055/commits/a576fc3b3ae8bc39ce05cd07bac46cc599a93a27
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expat/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ex/expat/package.nix b/pkgs/by-name/ex/expat/package.nix
index 429588cae9fb..d1522faa32a4 100644
--- a/pkgs/by-name/ex/expat/package.nix
+++ b/pkgs/by-name/ex/expat/package.nix
@@ -70,6 +70,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
     };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
   };
 
   __structuredAttrs = true;
@@ -82,5 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     license = lib.licenses.mit; # expat version
     pkgConfigModules = [ "expat" ];
+    cmakeConfigModules = [ "expat" ];
   };
 })
