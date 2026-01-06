From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.obspy: 1.4.2 -> 1.4.3-unstable-2025-08-21
Date: Tue, 06 Jan 2026 02:29:08 +0000
Message-ID: <477342.patch.9de4244a9271@nixpkgs.nixlore.dev>
In-Reply-To: <477342@nixpkgs.nixlore.dev>
References: <477342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477342/commits/9de4244a9271545c5b1259ce1a298e75f4fbb66b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incorporates https://github.com/obspy/obspy/pull/3587 to fix gcc build error
---
 pkgs/development/python-modules/obspy/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/obspy/default.nix b/pkgs/development/python-modules/obspy/default.nix
index 79414f34548e..c9dd4f7b46a2 100644
--- a/pkgs/development/python-modules/obspy/default.nix
+++ b/pkgs/development/python-modules/obspy/default.nix
@@ -18,14 +18,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "obspy";
-  version = "1.4.2";
+  version = "1.4.2-unstable-2025-08-21";
   pyproject = true;
 
+  # Applies a gcc fix that can't be applied as a patch due to other repo changes
   src = fetchFromGitHub {
     owner = "obspy";
     repo = "obspy";
-    tag = finalAttrs.version;
-    hash = "sha256-QBV9FRvUUy8/5KK5RdAXXLB8SK9llFy1XRnQ9T5bgcU=";
+    rev = "75bac0c96aa04a0e233e72a7c89ebe97a3b48954";
+    hash = "sha256-B55tVae8NRZZclekTvnxiFUk/bVijk7GpaccPFh15Xc=";
   };
 
   build-system = [ setuptools ];
@@ -50,7 +51,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python framework for seismological observatories";
     homepage = "https://www.obspy.org";
-    changelog = "https://github.com/obspy/obspy/releases/tag/${finalAttrs.src.tag}";
+    changelog = "https://github.com/obspy/obspy/releases/tag/v1.4.2";
     license = lib.licenses.lgpl3Only;
     maintainers = [ lib.maintainers.ametrine ];
   };
