From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonDocs: 3.14.6 -> 3.14.7
Date: Tue, 08 Sep 2026 19:14:53 +0000
Message-ID: <561386.patch.5de6d42bcb5d@nixpkgs.nixlore.dev>
In-Reply-To: <561386@nixpkgs.nixlore.dev>
References: <561386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561386/commits/5de6d42bcb5de2cfe99c72854091f23bce62136d
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/cpython/docs/3.14-texinfo.nix       | 6 +++---
 .../interpreters/python/cpython/docs/3.14-text.nix          | 6 +++---
 .../interpreters/python/cpython/docs/generate.sh            | 1 +
 3 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/docs/3.14-texinfo.nix b/pkgs/development/interpreters/python/cpython/docs/3.14-texinfo.nix
index 11da3ad47c4b..44c1e6087085 100644
--- a/pkgs/development/interpreters/python/cpython/docs/3.14-texinfo.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/3.14-texinfo.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "python314-docs-texinfo";
-  version = "3.14.6";
+  version = "3.14.7";
 
   src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.14.6/python-3.14.6-docs-texinfo.tar.bz2";
-    sha256 = "0nwdvgnxs6sik0d1kkl6fnnhxrvmj356i92abp84i33d4dy6i9hw";
+    url = "https://www.python.org/ftp/python/doc/3.14.7/python-3.14.7-docs-texinfo.tar.bz2";
+    sha256 = "sha256-FezukFw4rQTPbc8CUB1Afn3VgEDCvgaZAUGp+wv7AmI=";
   };
   installPhase = ''
     mkdir -p $out/share/info
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.14-text.nix b/pkgs/development/interpreters/python/cpython/docs/3.14-text.nix
index 8c69d7ef9422..b5496fb67648 100644
--- a/pkgs/development/interpreters/python/cpython/docs/3.14-text.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/3.14-text.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "python314-docs-text";
-  version = "3.14.6";
+  version = "3.14.7";
 
   src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.14.6/python-3.14.6-docs-text.tar.bz2";
-    sha256 = "0flqq4k9fq948gb3zim04znyxr21pfv8i4mrhh3qwna13fh897zg";
+    url = "https://www.python.org/ftp/python/doc/3.14.7/python-3.14.7-docs-text.tar.bz2";
+    sha256 = "sha256-CTat/lWLaXZ/50nMy/mddBxMG8CS13g6pGW2V0jRMoo=";
   };
   installPhase = ''
     mkdir -p $out/share/doc/python314
diff --git a/pkgs/development/interpreters/python/cpython/docs/generate.sh b/pkgs/development/interpreters/python/cpython/docs/generate.sh
index 12c523592a6c..179714d06567 100755
--- a/pkgs/development/interpreters/python/cpython/docs/generate.sh
+++ b/pkgs/development/interpreters/python/cpython/docs/generate.sh
@@ -50,6 +50,7 @@ EOF
         echo "Generating ${outfile}"
         url=$(echo -n $URL |sed -e "s,VERSION,${version},g" -e "s,TYPE,${type},")
         sha=$(nix-prefetch-url ${url} ${hash})
+        sha=$(nix hash convert --from nix32 --to sri --hash-algo sha256 "$sha")
 
 
         sed -e "s,VERSION,${version}," \
