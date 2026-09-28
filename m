From: "iridiae" <264424593+iridiae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.tesserocr: 2.11.0 -> 2.13.0
Date: Mon, 28 Sep 2026 21:46:15 +0000
Message-ID: <568034.patch.250ebf2d7f0d@nixpkgs.nixlore.dev>
In-Reply-To: <568034@nixpkgs.nixlore.dev>
References: <568034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568034/commits/250ebf2d7f0d8a9a1a122c80734aa17fc38afd81
X-GitHub-Login: iridiae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tesserocr/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/tesserocr/default.nix b/pkgs/development/python-modules/tesserocr/default.nix
index c104852f85df..269727c66037 100644
--- a/pkgs/development/python-modules/tesserocr/default.nix
+++ b/pkgs/development/python-modules/tesserocr/default.nix
@@ -22,23 +22,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tesserocr";
-  version = "2.11.0";
+  version = "2.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sirfz";
     repo = "tesserocr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DkwWTCsuDs9dmHjZ8CQrqfVJjWVxnn7Bx0UhylY/AMY=";
+    hash = "sha256-TDvwckPOnM30s0a+mTTcy/0ZZUb1fHpEO+LwwtseV3Q=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail \
-        "Cython>=3.0.0,<3.2.0" \
-        "Cython"
-  '';
-
   build-system = [
     cysignals
     cython
