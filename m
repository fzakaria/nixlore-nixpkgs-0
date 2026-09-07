From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] electron-bin: allow use of suid sandbox if available at runtime
Date: Mon, 07 Sep 2026 16:41:48 +0000
Message-ID: <560945.patch.3526d763e900@nixpkgs.nixlore.dev>
In-Reply-To: <560945@nixpkgs.nixlore.dev>
References: <560945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560945/commits/3526d763e90064f9fd932e0d802a696389f30985
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/binary/generic.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index 48825be4f3e7..afce5e8a4ea0 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -46,6 +46,7 @@ version: hashes:
 let
   pname = "electron";
 
+  sandboxExecutableName = "__electron_${lib.versions.major version}-bin-suid-sandbox";
   meta = {
     description = "Cross platform desktop application shell";
     homepage = "https://github.com/electron/electron";
@@ -140,8 +141,9 @@ let
 
     nativeBuildInputs = [
       unzip
-      makeWrapper
+      # important order for makeWrapper --run
       wrapGAppsHook3
+      makeWrapper
     ];
 
     dontUnpack = true;
@@ -158,7 +160,11 @@ let
 
     preFixup = ''
       makeWrapper "$out/libexec/electron/electron" $out/bin/electron \
-        "''${gappsWrapperArgs[@]}"
+        "''${gappsWrapperArgs[@]}" \
+        --run 'export CHROME_DEVEL_SANDBOX="$(
+                [ -x /run/wrappers/bin/${sandboxExecutableName} ] \
+                && echo /run/wrappers/bin/${sandboxExecutableName} \
+                || echo '$out'/libexec/electron/chrome-sandbox)"'
     '';
 
     postFixup = ''
