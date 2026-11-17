From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] home-assistant: 2026.11.1 -> 2026.11.2
Date: Tue, 17 Nov 2026 16:40:27 +0000
Message-ID: <589577.patch.f3659747f441@nixpkgs.nixlore.dev>
In-Reply-To: <589577@nixpkgs.nixlore.dev>
References: <589577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589577/commits/f3659747f4410e42554936e2bea095cc29228364
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant/core/releases/tag/2026.11.2
---
 .../home-assistant/component-packages.nix       |  2 +-
 pkgs/servers/home-assistant/default.nix         | 17 ++++++++++++++---
 pkgs/servers/home-assistant/frontend.nix        |  4 ++--
 pkgs/servers/home-assistant/tests.nix           |  1 +
 4 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 33440a7a9ad3..09b7568e77db 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2,7 +2,7 @@
 # Do not edit!
 
 {
-  version = "2026.11.1";
+  version = "2026.11.2";
   components = {
     "3_day_blinds" =
       ps: with ps; [
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 62ad532ba849..e4ccbfa97b07 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -142,7 +142,7 @@ let
   extraBuildInputs = extraPackages python3Packages;
 
   # Don't forget to run update-component-packages.py after updating
-  hassVersion = "2026.11.1";
+  hassVersion = "2026.11.2";
 
 in
 python3Packages.buildPythonApplication rec {
@@ -163,13 +163,13 @@ python3Packages.buildPythonApplication rec {
     owner = "home-assistant";
     repo = "core";
     tag = version;
-    hash = "sha256-8/BtkmYAs4yYphZ6ERjGzb24MhM39h9yAwCSMNSYsJY=";
+    hash = "sha256-mzF/j5Do5WNgYZy7yIKcECl6x+GOQ60XqHGFqP4JDpI=";
   };
 
   # Secondary source is pypi sdist for translations
   sdist = fetchPypi {
     inherit pname version;
-    hash = "sha256-M8rGVNtQnkJPrbB7YIXIwpObCQhzJHl/Dk6lNi6tyYw=";
+    hash = "sha256-PYNYfHdwvBywcfZTiOmGRzKAnVB34GkeN82c5MpKnKU=";
   };
 
   build-system = with python3Packages; [
@@ -218,6 +218,17 @@ python3Packages.buildPythonApplication rec {
       url = "https://github.com/home-assistant/core/commit/6d28a711aff72057de63bb1094cc8edea5cf5057.patch";
       hash = "sha256-J23tSnOxIvjaMq4UoVnHo1q/AeJwXJpjpp5PAYq/nqo=";
     })
+
+    (fetchpatch {
+      name = "anthropic-translation-entry_name.patch";
+      url = "https://github.com/home-assistant/core/commit/267390cae8efbe587312e092b8eb755634c72743.patch";
+      hash = "sha256-a5BLoiIvlfHXFyPlGeouDLpmfzcY7j5HcJ6NZ/Lg9bA=";
+    })
+    (fetchpatch {
+      name = "lamarzocco-translation_name.patch";
+      url = "https://github.com/home-assistant/core/commit/adfc64b934f9bc206134abc84bea40c683185365.patch";
+      hash = "sha256-DogsbOmzvJnVD+ewcwr0ZmP4+RWujMWtcT4fFPaICYo=";
+    })
   ];
 
   postPatch = ''
diff --git a/pkgs/servers/home-assistant/frontend.nix b/pkgs/servers/home-assistant/frontend.nix
index 6f88a6798798..832d0f4cc86a 100644
--- a/pkgs/servers/home-assistant/frontend.nix
+++ b/pkgs/servers/home-assistant/frontend.nix
@@ -8,7 +8,7 @@ buildPythonPackage (finalAttrs: {
   # the frontend version corresponding to a specific home-assistant version can be found here
   # https://github.com/home-assistant/home-assistant/blob/master/homeassistant/components/frontend/manifest.json
   pname = "home-assistant-frontend";
-  version = "20261028.5";
+  version = "20261028.6";
   format = "wheel";
 
   src = fetchPypi {
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     pname = "home_assistant_frontend";
     dist = "py3";
     python = "py3";
-    hash = "sha256-3yr3pFKWxnAd5BsdfoWCF5xIzPlCyhffC+qZqrQlhzA=";
+    hash = "sha256-ixE1eSEvNu9052zZmOVpBCLRCPSGx+pDlf4vWqISBqw=";
   };
 
   # there is nothing to strip in this package
diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
index 3982d01237db..641c2973f99b 100644
--- a/pkgs/servers/home-assistant/tests.nix
+++ b/pkgs/servers/home-assistant/tests.nix
@@ -137,6 +137,7 @@ let
     reolink = [
       # [2026.11.0] fixture wants a bare path to ffmpeg
       "tests/components/reolink/test_services.py::test_snapshot_past_service"
+      "tests/components/reolink/test_views.py::test_playback_baichuan"
     ];
     systemmonitor = [
       # sandbox doesn't grant access to /sys/class/power_supply
