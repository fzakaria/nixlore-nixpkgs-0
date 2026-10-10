From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] home-assistant: 2026.10.0 -> 2026.10.1
Date: Sat, 10 Oct 2026 16:53:42 +0000
Message-ID: <572549.patch.a5792f3db100@nixpkgs.nixlore.dev>
In-Reply-To: <572549@nixpkgs.nixlore.dev>
References: <572549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572549/commits/a5792f3db1000827cc977d7522d43c73105b406b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant/core/releases/tag/2026.10.1
---
 pkgs/servers/home-assistant/component-packages.nix       | 3 ++-
 pkgs/servers/home-assistant/default.nix                  | 6 +++---
 pkgs/servers/home-assistant/frontend.nix                 | 4 ++--
 pkgs/servers/home-assistant/update-component-packages.py | 1 +
 4 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 955903dac31d..7cbe0fba8934 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2,7 +2,7 @@
 # Do not edit!
 
 {
-  version = "2026.10.0";
+  version = "2026.10.1";
   components = {
     "3_day_blinds" =
       ps: with ps; [
@@ -9399,6 +9399,7 @@
     "sun"
     "sunricher_dali"
     "sunweg"
+    "supla"
     "surepetcare"
     "swiss_public_transport"
     "swisscom"
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 25b641581f20..557770d02bea 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -150,7 +150,7 @@ let
   extraBuildInputs = extraPackages python3Packages;
 
   # Don't forget to run update-component-packages.py after updating
-  hassVersion = "2026.10.0";
+  hassVersion = "2026.10.1";
 
 in
 python3Packages.buildPythonApplication rec {
@@ -171,13 +171,13 @@ python3Packages.buildPythonApplication rec {
     owner = "home-assistant";
     repo = "core";
     tag = version;
-    hash = "sha256-gc+GOGp11aFzSq8tG8q2gWq8m5KlnH1nXGGW5K0u2qw=";
+    hash = "sha256-f2/TKCp47cy+2jxyHnd0UM700mCWO42fYDu0ZACPOU4=";
   };
 
   # Secondary source is pypi sdist for translations
   sdist = fetchPypi {
     inherit pname version;
-    hash = "sha256-kQUNAkwDK4X4cBR3NS0QRwZWLYp1ydos/kkMI+qhPpI=";
+    hash = "sha256-fIr3Ove0ludyahl1u/Asyub9VDpNDwyq2WkOZWd5sBU=";
   };
 
   build-system = with python3Packages; [
diff --git a/pkgs/servers/home-assistant/frontend.nix b/pkgs/servers/home-assistant/frontend.nix
index bef5a8329382..78ab71c3243c 100644
--- a/pkgs/servers/home-assistant/frontend.nix
+++ b/pkgs/servers/home-assistant/frontend.nix
@@ -8,7 +8,7 @@ buildPythonPackage (finalAttrs: {
   # the frontend version corresponding to a specific home-assistant version can be found here
   # https://github.com/home-assistant/home-assistant/blob/master/homeassistant/components/frontend/manifest.json
   pname = "home-assistant-frontend";
-  version = "20260930.2";
+  version = "20260930.3";
   format = "wheel";
 
   src = fetchPypi {
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     pname = "home_assistant_frontend";
     dist = "py3";
     python = "py3";
-    hash = "sha256-KNnXHfY+lr0xg9NCXAw7pARG+k0Amkv0OW8xicjzI34=";
+    hash = "sha256-cArLHtoHsDzxBOA3MQV1xGJu1LpWhoqA9WhR1mG/HB4=";
   };
 
   # there is nothing to strip in this package
diff --git a/pkgs/servers/home-assistant/update-component-packages.py b/pkgs/servers/home-assistant/update-component-packages.py
index 7c096e0c9595..820a51cba3fc 100755
--- a/pkgs/servers/home-assistant/update-component-packages.py
+++ b/pkgs/servers/home-assistant/update-component-packages.py
@@ -39,6 +39,7 @@ PKG_SET = "home-assistant.python3Packages"
 # If some requirements are matched by multiple or no Python packages, the
 # following can be used to choose the correct one
 PKG_PREFERENCES = {
+    "anthropic": "anthropic",
     "av": "av",
     "fiblary3": "fiblary3-fork",  # https://github.com/home-assistant/core/issues/66466
     "fints": "fints",
