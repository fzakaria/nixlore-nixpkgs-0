From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libeconf: enable checks
Date: Tue, 24 Nov 2026 10:05:25 +0000
Message-ID: <592512.patch.ecb0d916955f@nixpkgs.nixlore.dev>
In-Reply-To: <592512@nixpkgs.nixlore.dev>
References: <592512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592512/commits/ecb0d916955f8ae6f303d902778188d1861b7edd
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libeconf/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libeconf/package.nix b/pkgs/by-name/li/libeconf/package.nix
index 7ff59099d830..b9f9286b3264 100644
--- a/pkgs/by-name/li/libeconf/package.nix
+++ b/pkgs/by-name/li/libeconf/package.nix
@@ -19,8 +19,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-FyEy65moNWG3djq5Tp4ZCZDqlwQH5yY9jQEJGEEe8bo=";
   };
 
+  postPatch = ''
+    patchShebangs tests/*.sh
+  ''
   # unsupported flags that we can just remove
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace meson.build \
       --replace-fail "'-ffat-lto-objects'," "" \
       --replace-fail "version_flag = ['-Wl,--version-script,@0@/@1@'.format(meson.current_source_dir(), mapfile)]" "version_flag = []"
@@ -34,6 +37,13 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
+  doCheck = stdenv.hostPlatform.isLinux; # various checks expect linux
+
+  # checks exact error message, which is different between our musl/glibc getopt
+  disabledTests = lib.optionals stdenv.hostPlatform.isMusl [
+    "libeconf:tst_econftool1"
+  ];
+
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     updateScript = nix-update-script { };
