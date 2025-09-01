From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] notonoto: fix
Date: Mon, 01 Sep 2025 13:15:10 +0000
Message-ID: <439185.patch.c4da30519c76@nixpkgs.nixlore.dev>
In-Reply-To: <439185@nixpkgs.nixlore.dev>
References: <439185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439185/commits/c4da30519c76d136d2431cf90b427e9bd3fc10b1
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notonoto-35/package.nix         | 6 ++++++
 pkgs/by-name/no/notonoto-console/package.nix    | 6 ++++++
 pkgs/by-name/no/notonoto-hs-35/package.nix      | 6 ++++++
 pkgs/by-name/no/notonoto-hs-console/package.nix | 6 ++++++
 pkgs/by-name/no/notonoto-hs/package.nix         | 6 ++++++
 pkgs/by-name/no/notonoto/package.nix            | 6 ++++++
 6 files changed, 36 insertions(+)

diff --git a/pkgs/by-name/no/notonoto-35/package.nix b/pkgs/by-name/no/notonoto-35/package.nix
index b228769dad89..6afc7772cca9 100644
--- a/pkgs/by-name/no/notonoto-35/package.nix
+++ b/pkgs/by-name/no/notonoto-35/package.nix
@@ -26,6 +26,12 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-1dbx4yC8gL41OEAE/LNDyoDb4xhAwV5h8oRmdlPULUo=";
   };
 
+  # ttfautohint: unrecognized option '--epoch'
+  postPatch = ''
+    substituteInPlace fonttools_script.py \
+      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)'
+  '';
+
   nativeBuildInputs = [
     fontforge
     python3'
diff --git a/pkgs/by-name/no/notonoto-console/package.nix b/pkgs/by-name/no/notonoto-console/package.nix
index 5eff724b672a..af1ea65fa978 100644
--- a/pkgs/by-name/no/notonoto-console/package.nix
+++ b/pkgs/by-name/no/notonoto-console/package.nix
@@ -26,6 +26,12 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-1dbx4yC8gL41OEAE/LNDyoDb4xhAwV5h8oRmdlPULUo=";
   };
 
+  # ttfautohint: unrecognized option '--epoch'
+  postPatch = ''
+    substituteInPlace fonttools_script.py \
+      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)'
+  '';
+
   nativeBuildInputs = [
     fontforge
     python3'
diff --git a/pkgs/by-name/no/notonoto-hs-35/package.nix b/pkgs/by-name/no/notonoto-hs-35/package.nix
index 6a487c143a60..8c1075613ace 100644
--- a/pkgs/by-name/no/notonoto-hs-35/package.nix
+++ b/pkgs/by-name/no/notonoto-hs-35/package.nix
@@ -26,6 +26,12 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-1dbx4yC8gL41OEAE/LNDyoDb4xhAwV5h8oRmdlPULUo=";
   };
 
+  # ttfautohint: unrecognized option '--epoch'
+  postPatch = ''
+    substituteInPlace fonttools_script.py \
+      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)'
+  '';
+
   nativeBuildInputs = [
     fontforge
     python3'
diff --git a/pkgs/by-name/no/notonoto-hs-console/package.nix b/pkgs/by-name/no/notonoto-hs-console/package.nix
index 6394fdc6b842..0d43b7764482 100644
--- a/pkgs/by-name/no/notonoto-hs-console/package.nix
+++ b/pkgs/by-name/no/notonoto-hs-console/package.nix
@@ -26,6 +26,12 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-1dbx4yC8gL41OEAE/LNDyoDb4xhAwV5h8oRmdlPULUo=";
   };
 
+  # ttfautohint: unrecognized option '--epoch'
+  postPatch = ''
+    substituteInPlace fonttools_script.py \
+      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)'
+  '';
+
   nativeBuildInputs = [
     fontforge
     python3'
diff --git a/pkgs/by-name/no/notonoto-hs/package.nix b/pkgs/by-name/no/notonoto-hs/package.nix
index be1cbe466900..eb680d2da876 100644
--- a/pkgs/by-name/no/notonoto-hs/package.nix
+++ b/pkgs/by-name/no/notonoto-hs/package.nix
@@ -26,6 +26,12 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-1dbx4yC8gL41OEAE/LNDyoDb4xhAwV5h8oRmdlPULUo=";
   };
 
+  # ttfautohint: unrecognized option '--epoch'
+  postPatch = ''
+    substituteInPlace fonttools_script.py \
+      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)'
+  '';
+
   nativeBuildInputs = [
     fontforge
     python3'
diff --git a/pkgs/by-name/no/notonoto/package.nix b/pkgs/by-name/no/notonoto/package.nix
index 36ca284845c7..dcc5d175b8bc 100644
--- a/pkgs/by-name/no/notonoto/package.nix
+++ b/pkgs/by-name/no/notonoto/package.nix
@@ -26,6 +26,12 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-1dbx4yC8gL41OEAE/LNDyoDb4xhAwV5h8oRmdlPULUo=";
   };
 
+  # ttfautohint: unrecognized option '--epoch'
+  postPatch = ''
+    substituteInPlace fonttools_script.py \
+      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)'
+  '';
+
   nativeBuildInputs = [
     fontforge
     python3'
