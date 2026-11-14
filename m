From: "Hannah Izzie Gesser" <hannah@cyclohexane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.graphql-subscription-manager: Add pkg-resources-backport
Date: Sat, 14 Nov 2026 18:01:16 +0000
Message-ID: <588288.patch.6a86aa379fa1@nixpkgs.nixlore.dev>
In-Reply-To: <588288@nixpkgs.nixlore.dev>
References: <588288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588288/commits/6a86aa379fa193dfbd35c1c327e44cc5fd73aed7
X-GitHub-Login: 497a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphql-subscription-manager/default.nix               | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/graphql-subscription-manager/default.nix b/pkgs/development/python-modules/graphql-subscription-manager/default.nix
index f1dc974f836d..5781bd2e4056 100644
--- a/pkgs/development/python-modules/graphql-subscription-manager/default.nix
+++ b/pkgs/development/python-modules/graphql-subscription-manager/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pkg-resources-backport,
   setuptools,
   websockets,
 }:
@@ -18,8 +19,12 @@ buildPythonPackage rec {
     hash = "sha256-6/REvY5QxsAPV41Pvg8vrJPYbDrGUrpOPn0vzIcCu0k=";
   };
 
-  propagatedBuildInputs = [
+  nativeBuildInputs = [
+    pkg-resources-backport
     setuptools
+  ];
+
+  propagatedBuildInputs = [
     websockets
   ];
 
