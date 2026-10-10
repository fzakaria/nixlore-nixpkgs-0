From: "Shivashis Padhi" <shivashispadhi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.noaa-coops: 0.4.0 -> 1.0.0
Date: Sat, 10 Oct 2026 11:12:06 +0000
Message-ID: <572454.patch.0dc0461e194e@nixpkgs.nixlore.dev>
In-Reply-To: <572454@nixpkgs.nixlore.dev>
References: <572454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572454/commits/0dc0461e194e1ac28d8325614226f56fdd6e77c3
X-GitHub-Login: plant99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.4.0 version's build was failing due to dependency resolution error.
The new version also uses hatchling build-backend instead of poetry.
---
 pkgs/development/python-modules/noaa-coops/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/noaa-coops/default.nix b/pkgs/development/python-modules/noaa-coops/default.nix
index 5289ae54d195..f46e551467fe 100644
--- a/pkgs/development/python-modules/noaa-coops/default.nix
+++ b/pkgs/development/python-modules/noaa-coops/default.nix
@@ -1,26 +1,25 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
   fetchPypi,
   pandas,
-  poetry-core,
   requests,
   zeep,
+  hatchling,
 }:
 
 buildPythonPackage rec {
   pname = "noaa-coops";
-  version = "0.4.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "noaa_coops";
     inherit version;
-    hash = "sha256-m3hTzUspYTMukwcj3uBbRahTmXbL1aJVD9NXfjwghB8=";
+    hash = "sha256-VF7mYnaZ2Qnk0DX64U9c2PQ1mMzWMk6IhA1qoYEAP94=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     pandas
