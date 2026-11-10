From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piglit: unstable-2026-05-04 -> 0-unstable-2026-11-09, fix build
Date: Tue, 10 Nov 2026 22:53:11 +0000
Message-ID: <586445.patch.04f4122619a6@nixpkgs.nixlore.dev>
In-Reply-To: <586445@nixpkgs.nixlore.dev>
References: <586445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586445/commits/04f4122619a6f4157871697998e7c570fcbc081a
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pi/piglit/mtime-should-be-an-int.patch    | 30 +++++++++++++++++++
 pkgs/by-name/pi/piglit/package.nix            |  8 +++--
 2 files changed, 35 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/pi/piglit/mtime-should-be-an-int.patch

diff --git a/pkgs/by-name/pi/piglit/mtime-should-be-an-int.patch b/pkgs/by-name/pi/piglit/mtime-should-be-an-int.patch
new file mode 100644
index 000000000000..1b6b918867a9
--- /dev/null
+++ b/pkgs/by-name/pi/piglit/mtime-should-be-an-int.patch
@@ -0,0 +1,30 @@
+From 64d189ecb28de51151ad644265c21f0328a009ca Mon Sep 17 00:00:00 2001
+From: Ross Burton <ross.burton@arm.com>
+Date: Thu, 22 Oct 2026 14:09:08 +0100
+Subject: [PATCH] tests/serializer: reproducible_mtime should be an int
+
+The mtime argument is an integer not a string, so parse it with int().
+
+Passing a string breaks piglit with Python 3.14.9, which does integer
+bound checks on the specified mtime.
+---
+ tests/serializer.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/tests/serializer.py b/tests/serializer.py
+index 5ee9a1578..f7fdadf43 100644
+--- a/tests/serializer.py
++++ b/tests/serializer.py
+@@ -140,7 +140,7 @@ def serializer(name, profile, outfile):
+     tree = et.ElementTree(root)
+     reproducible_mtime = None
+     if 'SOURCE_DATE_EPOCH' in os.environ:
+-        reproducible_mtime=os.environ['SOURCE_DATE_EPOCH']
++        reproducible_mtime=int(os.environ['SOURCE_DATE_EPOCH'])
+     with gzip.GzipFile(outfile, 'wb', mtime=reproducible_mtime) as f:
+         tree.write(f, encoding='utf-8', xml_declaration=True)
+ 
+-- 
+GitLab
+
+
diff --git a/pkgs/by-name/pi/piglit/package.nix b/pkgs/by-name/pi/piglit/package.nix
index b9b4c0bfdb3d..cfca55f19e44 100644
--- a/pkgs/by-name/pi/piglit/package.nix
+++ b/pkgs/by-name/pi/piglit/package.nix
@@ -29,14 +29,14 @@
 
 stdenv.mkDerivation {
   pname = "piglit";
-  version = "unstable-2026-05-04";
+  version = "0-unstable-2026-11-09";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "piglit";
-    rev = "1bb2910c3fced64396feddd205e356d80e5ff7d9";
-    hash = "sha256-/3OQeZiK7fHfPpSlFtbW7DLEFV3YFBL1cLMndXyxwYs=";
+    rev = "715bb8dd01bc7a3eb2cc76d8f12851bc787116df";
+    hash = "sha256-go2w2IF2TZqkwjeN7n83atMllapi+LuDXZuZhSvdmCs=";
   };
 
   buildInputs = [
@@ -79,6 +79,8 @@ stdenv.mkDerivation {
       --replace 'script_basename_noext = os.path.splitext(os.path.basename(__file__))[0]' 'script_basename_noext = "piglit"'
   '';
 
+  patches = [ ./mtime-should-be-an-int.patch ];
+
   postInstall = ''
     wrapProgram $out/bin/piglit \
       --prefix LD_LIBRARY_PATH : ${
