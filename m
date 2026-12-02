From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pelican: move to finalAttrs
Date: Wed, 02 Dec 2026 11:27:22 +0000
Message-ID: <596561.patch.c0b5e956a1e9@nixpkgs.nixlore.dev>
In-Reply-To: <596561@nixpkgs.nixlore.dev>
References: <596561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596561/commits/c0b5e956a1e9e4755e404e3bdda6eb2fe4b087ab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a5b7ff88700920520d7971c61bfa2f4fa472e1d6)
---
 pkgs/development/python-modules/pelican/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pelican/default.nix b/pkgs/development/python-modules/pelican/default.nix
index 58aac18bde23..cbc0e084b606 100644
--- a/pkgs/development/python-modules/pelican/default.nix
+++ b/pkgs/development/python-modules/pelican/default.nix
@@ -34,7 +34,7 @@
   pytest-xdist,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pelican";
   version = "4.12.0";
   pyproject = true;
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "getpelican";
     repo = "pelican";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-g/wm4ZA4KBMnvpe58ZQ7lTUBF6PywC4IivmBBco4F00=";
     # Remove unicode file names which leads to different checksums on HFS+
     # vs. other filesystems because of unicode normalisation.
@@ -119,10 +119,10 @@ buildPythonPackage rec {
   meta = {
     description = "Static site generator that requires no database or server-side logic";
     homepage = "https://getpelican.com/";
-    changelog = "https://github.com/getpelican/pelican/blob/${src.tag}/docs/changelog.rst";
+    changelog = "https://github.com/getpelican/pelican/blob/${finalAttrs.src.tag}/docs/changelog.rst";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       prikhi
     ];
   };
-}
+})
