From: "d-brasher" <175485311+d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] python3Packages.scalib: add nix-update-script
Date: Sun, 14 Jun 2026 00:12:03 +0000
Message-ID: <531500.patch.2ec4a11a78ab@nixpkgs.nixlore.dev>
In-Reply-To: <531500@nixpkgs.nixlore.dev>
References: <531500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531500/commits/2ec4a11a78abb311125854326ba3e8664fd7e75b
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scalib/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/scalib/default.nix b/pkgs/development/python-modules/scalib/default.nix
index b192e90198ae..eeda218af7e9 100644
--- a/pkgs/development/python-modules/scalib/default.nix
+++ b/pkgs/development/python-modules/scalib/default.nix
@@ -17,6 +17,8 @@
   pytest-cov-stub,
   scikit-learn,
   scipy,
+
+  nix-update-script,
 }:
 buildPythonPackage (finalAttrs: {
   pname = "scalib";
@@ -74,6 +76,8 @@ buildPythonPackage (finalAttrs: {
     numpy
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Side-Channel Analysis Library";
     homepage = "https://github.com/simple-crypto/scalib";
