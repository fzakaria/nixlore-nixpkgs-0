From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_08/10]_libxlsxwriter:_add_pkg-config_pass=E2=80=90throug?= =?utf-8?q?h_test?=
Date: Fri, 31 Oct 2025 14:29:39 +0000
Message-ID: <457259.patch.647d8286c203@nixpkgs.nixlore.dev>
In-Reply-To: <457259@nixpkgs.nixlore.dev>
References: <457259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457259/commits/647d8286c203c0d5caa71874970afe53eef78e07
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxlsxwriter/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libxlsxwriter/package.nix b/pkgs/by-name/li/libxlsxwriter/package.nix
index 9a154606d29e..45cae8187719 100644
--- a/pkgs/by-name/li/libxlsxwriter/package.nix
+++ b/pkgs/by-name/li/libxlsxwriter/package.nix
@@ -8,6 +8,7 @@
   openssl,
   python3,
   zlib,
+  testers,
   nix-update-script,
 }:
 
@@ -57,7 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
     python3.pkgs.pytest
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "C library for creating Excel XLSX files";
@@ -66,5 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ dotlambda ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "xlsxwriter" ];
   };
 })
