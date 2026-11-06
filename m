From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python3Packages.my-pv: 0.0.13 -> 0.0.16
Date: Fri, 06 Nov 2026 01:24:28 +0000
Message-ID: <583840.patch.0827b3d53ffb@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/0827b3d53ffb391e96ec0bd22a1163fb41497ae5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/my-PV/py-mypv/compare/0.0.13...0.0.16

Changelog: https://github.com/my-PV/py-mypv/releases/tag/0.0.16
---
 pkgs/development/python-modules/my-pv/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/my-pv/default.nix b/pkgs/development/python-modules/my-pv/default.nix
index 844e81516809..96798a31e601 100644
--- a/pkgs/development/python-modules/my-pv/default.nix
+++ b/pkgs/development/python-modules/my-pv/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "my-pv";
-  version = "0.0.13";
+  version = "0.0.16";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -21,9 +21,18 @@ buildPythonPackage (finalAttrs: {
     owner = "my-PV";
     repo = "py-mypv";
     tag = finalAttrs.version;
-    hash = "sha256-qzVm5L9C5dlaZA45kbrEGxWGDqFmM5HljU3b+YDk7C0=";
+    hash = "sha256-dwnklWA18a+oboOVrDHaQiU52wHxOfjxVlbQpmMJ0Cc=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatchling>=1.32.4" "hatchling"
+  '';
+
+  pythonRelaxDeps = [
+    "aiohttp"
+  ];
+
   build-system = [
     hatch-vcs
     hatchling
