From: "Alp" <67732998+alpblkba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki-mac-helper: fix version
Date: Fri, 11 Sep 2026 22:22:15 +0000
Message-ID: <562409.patch.af51f90a4f9c@nixpkgs.nixlore.dev>
In-Reply-To: <562409@nixpkgs.nixlore.dev>
References: <562409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562409/commits/af51f90a4f9c5aa67f3889bf12eec30ca9bb874a
X-GitHub-Login: alpblkba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

anki-mac-helper has its own package version independent of Anki. inheriting Anki's version causes the Python metadata check to compare 26.08 against the helper's actual version, 0.1.1.

Assisted-by: ChatGPT (GPT-5.6 Sol)
---
 pkgs/development/python-modules/anki-mac-helper/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/anki-mac-helper/default.nix b/pkgs/development/python-modules/anki-mac-helper/default.nix
index 9197c5e2cdad..75a7008bb8b4 100644
--- a/pkgs/development/python-modules/anki-mac-helper/default.nix
+++ b/pkgs/development/python-modules/anki-mac-helper/default.nix
@@ -9,7 +9,8 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "anki-mac-helper";
-  inherit (anki) version src;
+  version = "0.1.1";
+  inherit (anki) src;
   pyproject = true;
 
   sourceRoot = "${finalAttrs.src.name}/qt/mac";
