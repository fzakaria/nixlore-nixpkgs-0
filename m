From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libarchive: add setup hook
Date: Thu, 15 Oct 2026 09:24:38 +0000
Message-ID: <574369.patch.10188a00677e@nixpkgs.nixlore.dev>
In-Reply-To: <574369@nixpkgs.nixlore.dev>
References: <574369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574369/commits/10188a00677e11391ca6d82c2de17fe743cdbca8
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libarchive/package.nix   | 10 ++++++++++
 pkgs/by-name/li/libarchive/setup-hook.sh |  6 ++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/li/libarchive/setup-hook.sh

diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index 7164e86c9d7a..a00cbb9fb282 100644
--- a/pkgs/by-name/li/libarchive/package.nix
+++ b/pkgs/by-name/li/libarchive/package.nix
@@ -21,6 +21,8 @@
 
   # for passthru.tests
   cmake,
+  fetchzip,
+  libarchive,
   nix,
   samba,
   testers,
@@ -144,6 +146,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
 
+  setupHook = ./setup-hook.sh;
+
   meta = {
     homepage = "http://libarchive.org";
     description = "Multi-format archive and compression library";
@@ -167,6 +171,12 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
     };
+    fetchzipWithBsdtar =
+      testers.invalidateFetcherByDrvHash (fetchzip.override { unzip = libarchive; })
+        {
+          url = "https://github.com/libarchive/libarchive/archive/27cbc7827172698143e440801fc0ba39ccb4f1f5.zip";
+          hash = "sha256-/CoInUlOiFvR83mEeV3Tx+2SQGywWDQ4nY+NstE/cP4=";
+        };
   };
 
   # bsdtar is detected as "cannot" because its exec is internal to
diff --git a/pkgs/by-name/li/libarchive/setup-hook.sh b/pkgs/by-name/li/libarchive/setup-hook.sh
new file mode 100644
index 000000000000..69aea1869723
--- /dev/null
+++ b/pkgs/by-name/li/libarchive/setup-hook.sh
@@ -0,0 +1,6 @@
+unpackCmdHooks+=(_tryBsdtar)
+_tryBsdtar() {
+    if ! [[ "$(file -b --mime-type "$curSrc")" = "application/zip" ]]; then return 1; fi
+
+    bsdtar xf "$curSrc"
+}
