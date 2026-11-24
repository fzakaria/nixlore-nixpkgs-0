From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libseccomp: add pkgConfigModules/testMetaPkgConfig
Date: Tue, 24 Nov 2026 12:23:20 +0000
Message-ID: <592547.patch.d03350a9d786@nixpkgs.nixlore.dev>
In-Reply-To: <592547@nixpkgs.nixlore.dev>
References: <592547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592547/commits/d03350a9d7861b75e331b5b4e8193f11fb87ab25
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libseccomp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libseccomp/package.nix b/pkgs/by-name/li/libseccomp/package.nix
index f6a2ee7a34d2..200e5b5857dc 100644
--- a/pkgs/by-name/li/libseccomp/package.nix
+++ b/pkgs/by-name/li/libseccomp/package.nix
@@ -8,6 +8,7 @@
   gperf,
   nix-update-script,
   python3Packages,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -56,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
     tests = {
       inherit (python3Packages) seccomp;
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
   };
 
@@ -78,5 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [ thoughtpolice ];
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "libseccomp_project" finalAttrs.version;
+    pkgConfigModules = [ "libseccomp" ];
   };
 })
