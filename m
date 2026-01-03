From: "Andrei Lapshin" <alapshin@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.beancount: fix failing tests
Date: Sat, 03 Jan 2026 14:48:47 +0000
Message-ID: <476614.patch.288dadd7c969@nixpkgs.nixlore.dev>
In-Reply-To: <476614@nixpkgs.nixlore.dev>
References: <476614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476614/commits/288dadd7c969767c911bb3f4a6af9c958c9be6e2
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/beancount/default.nix           | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/beancount/default.nix b/pkgs/development/python-modules/beancount/default.nix
index 91afb6fe23ab..cc2b0bafc2dc 100644
--- a/pkgs/development/python-modules/beancount/default.nix
+++ b/pkgs/development/python-modules/beancount/default.nix
@@ -5,6 +5,7 @@
   buildPythonPackage,
   click,
   fetchFromGitHub,
+  fetchpatch2,
   flex,
   gnupg,
   meson,
@@ -26,6 +27,19 @@ buildPythonPackage rec {
     hash = "sha256-XWTgaBvB4/SONL44afvprZwJUVrkoda5XLGNxad0kec=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "accept-date-range-error-message-from-py3.14";
+      url = "https://salsa.debian.org/python-team/packages/beancount/-/raw/debian/sid/debian/patches/0003-Accept-date-range-error-message-from-py3.14.patch";
+      hash = "sha256-wqMTGSi4Gn5VADjV4MjZhFNWB3ThUhxvLYK7sentScQ=";
+    })
+    (fetchpatch2 {
+      name = "skip-ref-count-test-with-py3.14";
+      url = "https://salsa.debian.org/python-team/packages/beancount/-/raw/debian/sid/debian/patches/0004-Skip-refcount-test-with-py3.14.patch";
+      hash = "sha256-6P9xe15WBGaWpVYB2HfGfFHLMMmGkfnDwdjdktlSNxk=";
+    })
+  ];
+
   build-system = [
     meson
     meson-python
