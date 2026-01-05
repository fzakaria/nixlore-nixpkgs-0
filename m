From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/26] python3Packages.countryguess: use finalAttrs
Date: Mon, 05 Jan 2026 12:38:57 +0000
Message-ID: <477139.patch.216f7a575b79@nixpkgs.nixlore.dev>
In-Reply-To: <477139@nixpkgs.nixlore.dev>
References: <477139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477139/commits/216f7a575b79baca66816eb259279b4baf00e1fb
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/countryguess/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/countryguess/default.nix b/pkgs/development/python-modules/countryguess/default.nix
index 19d7f86c0256..21df86b448a9 100644
--- a/pkgs/development/python-modules/countryguess/default.nix
+++ b/pkgs/development/python-modules/countryguess/default.nix
@@ -7,7 +7,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "countryguess";
   version = "0.4.9";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     domain = "codeberg.org";
     owner = "plotski";
     repo = "countryguess";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-RlOOao6aU3MylghDyOeg3poYQw+0UhljN79/ZBLjq24=";
   };
 
@@ -37,4 +37,4 @@ buildPythonPackage rec {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ ambroisie ];
   };
-}
+})
