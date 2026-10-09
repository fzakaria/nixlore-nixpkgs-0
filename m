From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.phonemizer: refresh patches for v3.4.0
Date: Fri, 09 Oct 2026 20:21:12 +0000
Message-ID: <572233.patch.bedbecd5cf68@nixpkgs.nixlore.dev>
In-Reply-To: <572233@nixpkgs.nixlore.dev>
References: <572233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572233/commits/bedbecd5cf688b5ceb22e017822f925161e0e239
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../phonemizer/backend-paths.patch            | 23 ++++++++++++-------
 .../python-modules/phonemizer/default.nix     |  9 --------
 2 files changed, 15 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/phonemizer/backend-paths.patch b/pkgs/development/python-modules/phonemizer/backend-paths.patch
index 4b9f1fb4a70b..d605d4b07f47 100644
--- a/pkgs/development/python-modules/phonemizer/backend-paths.patch
+++ b/pkgs/development/python-modules/phonemizer/backend-paths.patch
@@ -1,18 +1,25 @@
 diff --git a/phonemizer/backend/espeak/wrapper.py b/phonemizer/backend/espeak/wrapper.py
-index 84a79f5..8abcae1 100644
+index 8679043a7d..3a511baae9 100644
 --- a/phonemizer/backend/espeak/wrapper.py
 +++ b/phonemizer/backend/espeak/wrapper.py
-@@ -143,12 +143,7 @@ class EspeakWrapper:
-                     f'is not a readable file')
+@@ -190,19 +190,7 @@ def library(cls):
+                 )
              return library.resolve()
  
 -        library = (
--                ctypes.util.find_library('espeak-ng') or
--                ctypes.util.find_library('espeak'))
+-            _find_library("espeak-ng")
+-            or _find_library("espeak")
+-            # The official espeak-ng Windows installer ships the DLL as
+-            # "libespeak-ng.dll". ctypes.util.find_library does not add a
+-            # "lib" prefix on Windows (unlike Linux, where it resolves
+-            # "espeak-ng" to "libespeak-ng.so"), so the two names above miss
+-            # a perfectly normal installation that is already on PATH.
+-            or _find_library("libespeak-ng")
+-            or _find_library("libespeak")
+-        )
 -        if not library:  # pragma: nocover
--            raise RuntimeError(
--                'failed to find espeak library')
-+        library = '@libespeak@'
+-            raise RuntimeError("failed to find espeak library")
++        library = "@libespeak@"
          return library
  
      def _fetch_version_and_path(self):
diff --git a/pkgs/development/python-modules/phonemizer/default.nix b/pkgs/development/python-modules/phonemizer/default.nix
index 5fcb812064a0..4737dcf8853e 100644
--- a/pkgs/development/python-modules/phonemizer/default.nix
+++ b/pkgs/development/python-modules/phonemizer/default.nix
@@ -4,7 +4,6 @@
   replaceVars,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch2,
   joblib,
   segments,
   attrs,
@@ -12,7 +11,6 @@
   typing-extensions,
   espeak-ng,
   setuptools,
-  pytest,
 }:
 
 buildPythonPackage rec {
@@ -32,13 +30,6 @@ buildPythonPackage rec {
       libespeak = "${lib.getLib espeak-ng}/lib/libespeak-ng${stdenv.hostPlatform.extensions.sharedLibrary}";
       # FIXME package festival
     })
-    # This patch is needed for python3Packages.misaki. See https://github.com/thewh1teagle/espeakng-loader?tab=readme-ov-file#usage-with-phonemizer
-    # and https://github.com/bootphon/phonemizer/pull/191.
-    (fetchpatch2 {
-      name = "pr191-add-option-to-use-custom-espeak-data-path.patch";
-      url = "https://github.com/bootphon/phonemizer/commit/cc1db4bfaf688fdfb8275fd83d218f06411455e6.patch?full_index=1";
-      hash = "sha256-PMeX7A9BBVLS3Sk/Lum85GpJzKXM5tULTWSURq3MD8E=";
-    })
   ];
 
   propagatedBuildInputs = [
