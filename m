From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.quantulum3: remove no longer needed `postPatch`
Date: Sat, 14 Nov 2026 07:16:38 +0000
Message-ID: <587995.patch.ff3927d8dc1a@nixpkgs.nixlore.dev>
In-Reply-To: <587995@nixpkgs.nixlore.dev>
References: <587995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587995/commits/ff3927d8dc1a7c95db04fcb8a17fc70575ff9c3f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

due to using `fetchFromGitHub`
---
 pkgs/development/python-modules/quantulum3/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/quantulum3/default.nix b/pkgs/development/python-modules/quantulum3/default.nix
index fb5820fcd7dd..940c09016b2b 100644
--- a/pkgs/development/python-modules/quantulum3/default.nix
+++ b/pkgs/development/python-modules/quantulum3/default.nix
@@ -28,11 +28,6 @@ buildPythonPackage {
     hash = "sha256-gE5JNUkIa+x/ottgXEf1WlieUG9mEcKjl3GSC2fWATY=";
   };
 
-  postPatch = ''
-    substituteInPlace quantulum3/__init__.py \
-      --replace-fail 'VERSION = (0, 9, 0)' 'VERSION = (0, 10, 0)'
-  '';
-
   dependencies = [
     inflect
     num2words
