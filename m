From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sickgear: 3.33.2 -> 3.34.10
Date: Fri, 16 Jan 2026 23:23:57 +0000
Message-ID: <480847.patch.2811648febeb@nixpkgs.nixlore.dev>
In-Reply-To: <480847@nixpkgs.nixlore.dev>
References: <480847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480847/commits/2811648febeb4058d84f70651bb2d4a33a286580
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sickgear/package.nix             | 10 +++-------
 .../patches/override-python-version-check.patch  | 16 ----------------
 2 files changed, 3 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/by-name/si/sickgear/patches/override-python-version-check.patch

diff --git a/pkgs/by-name/si/sickgear/package.nix b/pkgs/by-name/si/sickgear/package.nix
index 4833009b7d4b..8f3e7f221d0a 100644
--- a/pkgs/by-name/si/sickgear/package.nix
+++ b/pkgs/by-name/si/sickgear/package.nix
@@ -17,19 +17,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sickgear";
-  version = "3.33.2";
+  version = "3.34.10";
 
   src = fetchFromGitHub {
     owner = "SickGear";
     repo = "SickGear";
-    rev = "release_${finalAttrs.version}";
-    hash = "sha256-8cynBaVbFDI1hNwP03crkOf8Av+NCWr0xJLsZJpHLGs=";
+    tag = "release_${finalAttrs.version}";
+    hash = "sha256-+m5KM1QSIxGr+iCpPjiWRAVeGhp/UGTLF9ZOyfHRqZc=";
   };
 
-  patches = [
-    ./patches/override-python-version-check.patch
-  ];
-
   dontBuild = true;
   doCheck = false;
 
diff --git a/pkgs/by-name/si/sickgear/patches/override-python-version-check.patch b/pkgs/by-name/si/sickgear/patches/override-python-version-check.patch
deleted file mode 100644
index 983058660498..000000000000
--- a/pkgs/by-name/si/sickgear/patches/override-python-version-check.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/sickgear.py b/sickgear.py
-index c37e2b01..d69704a3 100755
---- a/sickgear.py
-+++ b/sickgear.py
-@@ -41,10 +41,7 @@ versions = [((3, 8, 0), (3, 8, 16)),
-             ((3, 10, 0), (3, 11, 3))]  # inclusive version ranges
- if not any(list(map(lambda v: v[0] <= sys.version_info[:3] <= v[1], versions))) and not int(os.environ.get('PYT', 0)):
-     major, minor, micro = sys.version_info[:3]
--    print('Python %s.%s.%s detected.' % (major, minor, micro))
--    print('Sorry, SickGear requires a Python version %s' % ', '.join(map(
--        lambda r: '%s - %s' % tuple(map(lambda v: str(v).replace(',', '.')[1:-1], r)), versions)))
--    sys.exit(1)
-+    pass
- 
- sys.path.insert(1, os.path.abspath(os.path.join(os.path.dirname(__file__), 'lib')))
- is_win = 'win' == sys.platform[0:3]
