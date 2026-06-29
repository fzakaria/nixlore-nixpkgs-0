From: "deinferno" <14363193+deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ifupdown-ng: unstable-2025-09-12 -> 0.13.0, fix dependencies and check
Date: Mon, 29 Jun 2026 18:23:29 +0000
Message-ID: <536753.patch.7504f4841890@nixpkgs.nixlore.dev>
In-Reply-To: <536753@nixpkgs.nixlore.dev>
References: <536753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536753/commits/7504f484189059fdd7e5bd0f72160d1aaf397b7a
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/if/ifupdown-ng/package.nix | 61 +++++++++++++++++--------
 1 file changed, 41 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/if/ifupdown-ng/package.nix b/pkgs/by-name/if/ifupdown-ng/package.nix
index b7587026dad5..028e8bda1e51 100644
--- a/pkgs/by-name/if/ifupdown-ng/package.nix
+++ b/pkgs/by-name/if/ifupdown-ng/package.nix
@@ -4,19 +4,18 @@
   fetchFromGitHub,
   libbsd,
   pkg-config,
-  coreutils,
-  iproute2,
+  atf,
+  kyua,
 }:
-
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ifupdown-ng";
-  version = "unstable-2025-09-12";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "ifupdown-ng";
     repo = "ifupdown-ng";
-    rev = "fb07d0824b20d178e7acca9e85296822ac2539ac";
-    hash = "sha256-c06NbF0LpyK3hTMxCeWyQcUP9dL17hOm3993wjW/OzQ=";
+    rev = "ifupdown-ng-${finalAttrs.version}";
+    hash = "sha256-+M8c59LjJlO1Vdl+Lo5EXjMEaHWemGWvBsDw/MaY/IE=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -24,22 +23,16 @@ stdenv.mkDerivation {
   buildInputs = [ libbsd ];
 
   postPatch = ''
-    # The Makefile hardcodes -static; remove it to build dynamically.
-    substituteInPlace Makefile \
-      --replace-fail ' -static ' ' '
-
-    # replace _PATH_STDPATH with a path that includes nix store locations.
+    # replace _PATH_STDPATH with a path inherited from parent process.
     # ifupdown-ng sets PATH to this value before running executor scripts.
     substituteInPlace libifupdown/lifecycle.c \
-      --replace-fail '_PATH_STDPATH' '"${
-        lib.makeBinPath [
-          iproute2
-          coreutils
-        ]
-      }:/usr/bin:/bin"'
+      --replace-fail '_PATH_STDPATH' 'getenv("PATH")'
 
     # remove hardcoded FHS paths from executor scripts so they use PATH lookup.
     substituteInPlace executors/linux/dhcp \
+      --replace-fail '[ -x /sbin/dhcpcd ]' 'command -v dhcpcd >/dev/null' \
+      --replace-fail '[ -x /usr/sbin/dhclient ]' 'command -v dhclient >/dev/null' \
+      --replace-fail '[ -x /sbin/udhcpc ]' 'command -v udhcpc >/dev/null' \
       --replace-fail '/sbin/dhcpcd' 'dhcpcd' \
       --replace-fail '/usr/sbin/dhclient' 'dhclient' \
       --replace-fail '/sbin/udhcpc' 'udhcpc'
@@ -49,6 +42,24 @@ stdenv.mkDerivation {
       --replace-fail '/sbin/wpa_passphrase' 'wpa_passphrase' \
       --replace-fail '/sbin/wpa_supplicant' 'wpa_supplicant' \
       --replace-fail '/usr/sbin/iwconfig' 'iwconfig'
+    substituteInPlace tests/linux/dhcp_test \
+      --replace-fail '/sbin/dhcpcd' 'dhcpcd' \
+      --replace-fail '/usr/sbin/dhclient' 'dhclient' \
+      --replace-fail '/sbin/udhcpc' 'udhcpc'
+    patchShebangs --build tests
+
+    # remove all uses of "which" command, in case of gre allow mock to pass without ip binary in PATH
+    substituteInPlace executors/linux/batman \
+      --replace-fail 'which' 'command -v'
+    substituteInPlace executors/linux/bridge \
+      --replace-fail 'which' 'command -v'
+    substituteInPlace executors/linux/gre \
+      --replace-fail 'which ip' 'command -v ip || echo "none"'
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isStatic) ''
+    # The Makefile hardcodes -static; remove it to build dynamically.
+    substituteInPlace Makefile \
+      --replace-fail ' -static ' ' '
   '';
 
   makeFlags = [
@@ -60,6 +71,13 @@ stdenv.mkDerivation {
     "DESTDIR=${placeholder "out"}"
   ];
 
+  doCheck = true;
+
+  nativeCheckInputs = [
+    atf
+    kyua
+  ];
+
   meta = {
     description = "Next-generation network interface configuration tool";
     longDescription = ''
@@ -70,6 +88,9 @@ stdenv.mkDerivation {
     homepage = "https://github.com/ifupdown-ng/ifupdown-ng";
     license = lib.licenses.isc;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ aanderse ];
+    maintainers = with lib.maintainers; [
+      aanderse
+      deinferno
+    ];
   };
-}
+})
