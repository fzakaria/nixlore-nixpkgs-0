From: "tgi74000" <tgi74@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonobus: enforce cpp standard version to fix versioninfo compile errors
Date: Tue, 03 Nov 2026 10:09:10 +0000
Message-ID: <582624.patch.ab6e1c994f53@nixpkgs.nixlore.dev>
In-Reply-To: <582624@nixpkgs.nixlore.dev>
References: <582624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582624/commits/ab6e1c994f5310a5975fe3637ad200b6e6fbcf07
X-GitHub-Login: tgi74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonobus/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/so/sonobus/package.nix b/pkgs/by-name/so/sonobus/package.nix
index 7ad0b14b6e66..ce77da4689b5 100644
--- a/pkgs/by-name/so/sonobus/package.nix
+++ b/pkgs/by-name/so/sonobus/package.nix
@@ -87,6 +87,12 @@ stdenv.mkDerivation (finalAttrs: {
     "-ffat-lto-objects"
   ];
 
+  # needed to fix a VersionInfo compile error with more recent versions of c++ standard
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
+    (lib.cmakeBool "CMAKE_CXX_STANDARD_REQUIRED" true)
+  ];
+
   postPatch = lib.optionalString (stdenv.hostPlatform.isLinux) ''
     patchShebangs linux/install.sh
   '';
