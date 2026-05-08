From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/39] arcanechat-tui: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:49:57 +0000
Message-ID: <518115.patch.e7a7fbaff520@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/e7a7fbaff52090e5f09b0c3b8f29b9a6b57172c8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arcanechat-tui/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arcanechat-tui/package.nix b/pkgs/by-name/ar/arcanechat-tui/package.nix
index ffe8921ffb65..224da18fcf6f 100644
--- a/pkgs/by-name/ar/arcanechat-tui/package.nix
+++ b/pkgs/by-name/ar/arcanechat-tui/package.nix
@@ -1,12 +1,13 @@
 {
   lib,
   python3,
+  python3Packages,
   fetchFromGitHub,
   testers,
   arcanechat-tui,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "arcanechat-tui";
   version = "0.12.0";
   pyproject = true;
@@ -25,7 +26,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = true;
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python3Packages; [
     appdirs
     deltachat2
     urwid
