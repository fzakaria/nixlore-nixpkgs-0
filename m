From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.aioharmony: migrate to finalAttrs
Date: Sat, 19 Sep 2026 08:39:38 +0000
Message-ID: <564835.patch.3cb071f70dd3@nixpkgs.nixlore.dev>
In-Reply-To: <564835@nixpkgs.nixlore.dev>
References: <564835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564835/commits/3cb071f70dd377ae968f42fa03a6b4e05a9949f9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioharmony/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aioharmony/default.nix b/pkgs/development/python-modules/aioharmony/default.nix
index d78799972546..1275f3d2de5c 100644
--- a/pkgs/development/python-modules/aioharmony/default.nix
+++ b/pkgs/development/python-modules/aioharmony/default.nix
@@ -11,7 +11,7 @@
   slixmpp,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aioharmony";
   version = "1.0.10";
   pyproject = true;
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Harmony-Libs";
     repo = "aioharmony";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-j4VlYxGd3I6SLZjJUOSZW9hyfSkX04L/8CGBWp7vTj0=";
   };
 
@@ -44,9 +44,9 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://github.com/Harmony-Libs/aioharmony";
-    description = "Python library for interacting the Logitech Harmony devices";
-    mainProgram = "aioharmony";
+    description = "Python library for interacting with the Logitech Harmony devices";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ oro ];
+    mainProgram = "aioharmony";
   };
-}
+})
