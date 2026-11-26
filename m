From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] zapzap: add patch to support setting dict lookup path
Date: Thu, 26 Nov 2026 11:21:34 +0000
Message-ID: <593578.patch.7302372f1475@nixpkgs.nixlore.dev>
In-Reply-To: <593578@nixpkgs.nixlore.dev>
References: <593578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593578/commits/7302372f1475ba2b6ffe91ad8eb2d95bad40148b
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c3b56f4f371cce16f12a63124217a4e4f7d5daf6)
---
 pkgs/by-name/za/zapzap/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
index 6f00cbb73383..7a6d8ff0fead 100644
--- a/pkgs/by-name/za/zapzap/package.nix
+++ b/pkgs/by-name/za/zapzap/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   python3Packages,
   qt6,
 }:
@@ -17,6 +18,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-0LrIx7k9b0+zsmezjF6CmJo4nqU7GPW1HHWAUVVnbzk=";
   };
 
+  patches = [
+    # Support setting dict lookup path. Remove with next release.
+    (fetchpatch {
+      url = "https://github.com/rafatosta/zapzap/commit/3517079e8fbd3853fe184c393137709de68f020e.patch";
+      hash = "sha256-Eqy483+mJHLHsS21B8LnJ9oIqwTRCMVKhHBO8hleBh4=";
+    })
+  ];
+
   nativeBuildInputs = [
     qt6.wrapQtAppsHook
   ];
