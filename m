From: "The one with the braid" <info@braid.business>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccid: 1.7.1 -> 1.8.4
Date: Mon, 05 Oct 2026 19:06:33 +0000
Message-ID: <570586.patch.00ce93b8aeed@nixpkgs.nixlore.dev>
In-Reply-To: <570586@nixpkgs.nixlore.dev>
References: <570586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570586/commits/00ce93b8aeedc09dcd9edec952d96711df86ec44
X-GitHub-Login: TheOneWithTheBraid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add additional patch for the added meson variable `serialconfdir`,
  https://github.com/LudovicRousseau/CCID/commit/c04ec2188a5e49ffaf052568e6208cf39c3354a6

Signed-off-by: The one with the braid <info@braid.business>
---
 pkgs/by-name/cc/ccid/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cc/ccid/package.nix b/pkgs/by-name/cc/ccid/package.nix
index ba7deb2d9624..ca3dc79eca8f 100644
--- a/pkgs/by-name/cc/ccid/package.nix
+++ b/pkgs/by-name/cc/ccid/package.nix
@@ -15,20 +15,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ccid";
-  version = "1.7.1";
+  version = "1.8.4";
 
   src = fetchFromGitHub {
     owner = "LudovicRousseau";
     repo = "CCID";
     tag = finalAttrs.version;
-    hash = "sha256-5GkpsrjGFfiGDNIhU9zsx0p7/MSVra1fse9yFhjGSFU=";
+    hash = "sha256-DzmNGIa26p0MqcTljGgHdz0+JlMvszqmviMbZPAfXbk=";
   };
 
   postPatch = ''
     patchShebangs .
-    substituteInPlace meson.build --replace-fail \
-      "pcsc_dep.get_variable('usbdropdir')" \
-      "'$out/pcsc/drivers'"
+    substituteInPlace meson.build \
+      --replace-fail "pcsc_dep.get_variable('usbdropdir')" "'$out/pcsc/drivers'" \
+      --replace-fail "pcsc_dep.get_variable('serialconfdir')" "'$out/etc/reader.conf.d'"
   '';
 
   mesonFlags = [
