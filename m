From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] picard: relax pyobjc deps
Date: Wed, 07 Oct 2026 21:00:50 +0000
Message-ID: <571501.patch.8b5e89eee718@nixpkgs.nixlore.dev>
In-Reply-To: <571501@nixpkgs.nixlore.dev>
References: <571501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571501/commits/8b5e89eee7187fbd84063d9b2865c0364cd54103
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picard/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index 4e21a9e7934e..3f34e5c139c6 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   python3Packages,
   fetchFromGitHub,
+  fetchpatch,
 
   gettext,
   qt6,
@@ -26,6 +27,18 @@ python3Packages.buildPythonApplication (finalAttrs: {
     tag = "release-${finalAttrs.version}";
     hash = "sha256-xkDQU788dcTkN6/54AI8UXNDnN+RkX4F8PlbDTlck6k=";
   };
+  patches = [
+    # pyobjc version constraint bump:
+    # https://github.com/metabrainz/picard/pull/3634
+    (fetchpatch {
+      url = "https://github.com/metabrainz/picard/commit/956515bf9ecaee22ed0316a33080d580371d894a.patch";
+      includes = [
+        # The only file really needed - the rest are lockfiles
+        "pyproject.toml"
+      ];
+      hash = "sha256-+ZJ3m590kR5OjHBQPUYUIltGz54a9wJtWVHRq0uq6AQ=";
+    })
+  ];
 
   nativeBuildInputs = [
     gettext
