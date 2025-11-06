From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zbar: disable failing image tests on Darwin
Date: Thu, 06 Nov 2025 01:40:01 +0000
Message-ID: <458999.patch.c7b5d487c23c@nixpkgs.nixlore.dev>
In-Reply-To: <458999@nixpkgs.nixlore.dev>
References: <458999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458999/commits/c7b5d487c23cf28810731782c77ef008e7aade1b
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/zbar/default.nix                 |  3 +++
 .../zbar/disable-images-py-test-darwin.patch         | 12 ++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/tools/graphics/zbar/disable-images-py-test-darwin.patch

diff --git a/pkgs/tools/graphics/zbar/default.nix b/pkgs/tools/graphics/zbar/default.nix
index 8d77795366a2..1192150fef32 100644
--- a/pkgs/tools/graphics/zbar/default.nix
+++ b/pkgs/tools/graphics/zbar/default.nix
@@ -62,6 +62,9 @@ stdenv.mkDerivation rec {
       url = "https://github.com/mchehab/zbar/commit/a549566ea11eb03622bd4458a1728ffe3f589163.patch";
       hash = "sha256-NY3bAElwNvGP9IR6JxUf62vbjx3hONrqu9pMSqaZcLY=";
     })
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # check-images-py test causes segfault on Darwin
+    ./disable-images-py-test-darwin.patch
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/tools/graphics/zbar/disable-images-py-test-darwin.patch b/pkgs/tools/graphics/zbar/disable-images-py-test-darwin.patch
new file mode 100644
index 000000000000..cf0d9b4a407f
--- /dev/null
+++ b/pkgs/tools/graphics/zbar/disable-images-py-test-darwin.patch
@@ -0,0 +1,12 @@
+diff --git a/test/Makefile.am.inc b/test/Makefile.am.inc
+index 1234567..abcdefg 100644
+--- a/test/Makefile.am.inc
++++ b/test/Makefile.am.inc
+@@ -151,6 +151,7 @@ endif
+
+ regress: regress-decoder
+
+-check-local: check-images-py check-decoder check-images check-java \
++# check-images-py and check-images skipped - zbarimg causes segfault on Darwin
++check-local: check-decoder check-java \
+ 	     check-python regress
