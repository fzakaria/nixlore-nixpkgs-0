From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python313Packages.emojis: remove let
Date: Sat, 16 Aug 2025 11:10:07 +0000
Message-ID: <434200.patch.d290412b3bbe@nixpkgs.nixlore.dev>
In-Reply-To: <434200@nixpkgs.nixlore.dev>
References: <434200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434200/commits/d290412b3bbedfd8a8b09db70ae0ecee1a942351
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/emojis/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/emojis/default.nix b/pkgs/development/python-modules/emojis/default.nix
index a2765a98f9a1..c8d52ad0f5af 100644
--- a/pkgs/development/python-modules/emojis/default.nix
+++ b/pkgs/development/python-modules/emojis/default.nix
@@ -7,12 +7,10 @@
   pkgs,
   lib,
 }:
-let
-  version = "0.7.0";
-in
-buildPythonPackage {
+
+buildPythonPackage rec {
   pname = "emojis";
-  inherit version;
+  version = "0.7.0";
   pyproject = true;
 
   build-system = [ setuptools ];
