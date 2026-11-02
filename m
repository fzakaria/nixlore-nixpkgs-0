From: "Adam Thompson-Sharpe" <hi@adamts.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.anki-mac-helper: fix build
Date: Mon, 02 Nov 2026 21:55:27 +0000
Message-ID: <582429.patch.b0a6de8790c2@nixpkgs.nixlore.dev>
In-Reply-To: <582429@nixpkgs.nixlore.dev>
References: <582429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582429/commits/b0a6de8790c2cdec5f0feb99428f7993e8af962d
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken since the upstream version in pyproject.toml does not
match the version of Anki. At the time of writing, upstream Anki is at
version 26.09.3 while this package is at version 0.1.1.

(cherry picked from commit f4c03a7c7fd41f19a2b54b48393f1c7ecaf20771)

[Uses substituteInPlace since pyprojectVersionPatchHook is not on
 release-26.05]
---
 pkgs/development/python-modules/anki-mac-helper/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/anki-mac-helper/default.nix b/pkgs/development/python-modules/anki-mac-helper/default.nix
index 9197c5e2cdad..9358c6cb1da7 100644
--- a/pkgs/development/python-modules/anki-mac-helper/default.nix
+++ b/pkgs/development/python-modules/anki-mac-helper/default.nix
@@ -17,6 +17,12 @@ buildPythonPackage (finalAttrs: {
   build-system = [ hatchling ];
   nativeBuildInputs = [ swift ];
 
+  # Rewrite upstream version to match main Anki version
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0.1.1"' 'version = "${finalAttrs.version}"'
+  '';
+
   # This is intended to emulate github:ankitects/anki/qt/mac/helper_build.py,
   # but targets the platform directly instead of universal binary + lipo.
   preBuild = ''
