From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fromager: fix tests
Date: Wed, 29 Oct 2025 02:05:11 +0000
Message-ID: <456645.patch.48d0d593c392@nixpkgs.nixlore.dev>
In-Reply-To: <456645@nixpkgs.nixlore.dev>
References: <456645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456645/commits/48d0d593c39242c870c44786c1780d9b5d1f335f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable a test that relies on a (now private) `wheel.cli` module.
---
 pkgs/by-name/fr/fromager/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fr/fromager/package.nix b/pkgs/by-name/fr/fromager/package.nix
index f9edb2825bd1..4dcffcea230a 100644
--- a/pkgs/by-name/fr/fromager/package.nix
+++ b/pkgs/by-name/fr/fromager/package.nix
@@ -53,6 +53,11 @@ python3.pkgs.buildPythonApplication rec {
     "fromager"
   ];
 
+  disabledTestPaths = [
+    # Depends on wheel.cli module that is private since wheel 0.46.0
+    "tests/test_wheels.py"
+  ];
+
   meta = {
     description = "Wheel maker";
     homepage = "https://pypi.org/project/fromager/";
