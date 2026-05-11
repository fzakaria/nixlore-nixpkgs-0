From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.willow: disable flaky test
Date: Mon, 11 May 2026 02:46:37 +0000
Message-ID: <518910.patch.2b373a41363b@nixpkgs.nixlore.dev>
In-Reply-To: <518910@nixpkgs.nixlore.dev>
References: <518910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518910/commits/2b373a41363b0b179094e6d53c761dcde8b8f4b8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a2755f65ee720880cc1d57c50d8bee36ea085a45)
---
 pkgs/development/python-modules/willow/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/willow/default.nix b/pkgs/development/python-modules/willow/default.nix
index ab76e36017cf..eaaa62780d3b 100644
--- a/pkgs/development/python-modules/willow/default.nix
+++ b/pkgs/development/python-modules/willow/default.nix
@@ -48,6 +48,11 @@ buildPythonPackage rec {
   ]
   ++ optional-dependencies.heif;
 
+  disabledTests = [
+    # Flaky: wand.exceptions.MissingDelegateError: no decode delegate for this image format
+    "test_gif"
+  ];
+
   meta = {
     description = "Python image library that sits on top of Pillow, Wand and OpenCV";
     homepage = "https://github.com/torchbox/Willow/";
