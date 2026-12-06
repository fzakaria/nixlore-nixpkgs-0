From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] picard: 3.0.5 -> 3.0.6
Date: Sun, 06 Dec 2026 17:28:59 +0000
Message-ID: <598381.patch.1edddf454b9d@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/1edddf454b9da229ebafc10a09d8fa1fb3a621c7
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/metabrainz/picard/releases/tag/release-3.0.6
Diff: https://github.com/metabrainz/picard/compare/release-3.0.5...release-3.0.6
---
 pkgs/by-name/pi/picard/package.nix | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index 3f34e5c139c6..a9440faae5a5 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   python3Packages,
   fetchFromGitHub,
-  fetchpatch,
 
   gettext,
   qt6,
@@ -18,27 +17,15 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "picard";
-  version = "3.0.5";
+  version = "3.0.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "metabrainz";
     repo = "picard";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-xkDQU788dcTkN6/54AI8UXNDnN+RkX4F8PlbDTlck6k=";
+    hash = "sha256-vm4YUEF9CekhbHImKx9sYvVSQsEm0Iuq+MyV2uRdUJE=";
   };
-  patches = [
-    # pyobjc version constraint bump:
-    # https://github.com/metabrainz/picard/pull/3634
-    (fetchpatch {
-      url = "https://github.com/metabrainz/picard/commit/956515bf9ecaee22ed0316a33080d580371d894a.patch";
-      includes = [
-        # The only file really needed - the rest are lockfiles
-        "pyproject.toml"
-      ];
-      hash = "sha256-+ZJ3m590kR5OjHBQPUYUIltGz54a9wJtWVHRq0uq6AQ=";
-    })
-  ];
 
   nativeBuildInputs = [
     gettext
