From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam-lancache-prefill: 3.6.1 -> 3.7.2
Date: Sat, 21 Nov 2026 09:51:56 +0000
Message-ID: <591226.patch.d29fcfd499d9@nixpkgs.nixlore.dev>
In-Reply-To: <591226@nixpkgs.nixlore.dev>
References: <591226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591226/commits/d29fcfd499d93f2373c119b112a5d00dcf99aff1
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/st/steam-lancache-prefill/deps.json   | 6 +++---
 pkgs/by-name/st/steam-lancache-prefill/package.nix | 7 +++++--
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/st/steam-lancache-prefill/deps.json b/pkgs/by-name/st/steam-lancache-prefill/deps.json
index a8dbe1318f73..1bbe76839d31 100644
--- a/pkgs/by-name/st/steam-lancache-prefill/deps.json
+++ b/pkgs/by-name/st/steam-lancache-prefill/deps.json
@@ -5,9 +5,9 @@
     "hash": "sha256-8MWfDkTyotnouLwZASK27lM32NoGCLPLr4sBBqPkJFI="
   },
   {
-    "pname": "AutoMapper",
-    "version": "11.0.1",
-    "hash": "sha256-47l2b8IWIyaOKl5KTpVAPeEL6ZMGlzoFCWby2QIrPfw="
+    "pname": "BepInEx.AssemblyPublicizer.MSBuild",
+    "version": "0.4.2",
+    "hash": "sha256-Q1TGgv3Nm1Q6QTqw8a96KLkk9XUgjpTxiaBHZsj2aDk="
   },
   {
     "pname": "ByteSize",
diff --git a/pkgs/by-name/st/steam-lancache-prefill/package.nix b/pkgs/by-name/st/steam-lancache-prefill/package.nix
index 563a0074cdb8..8d6d1327916c 100644
--- a/pkgs/by-name/st/steam-lancache-prefill/package.nix
+++ b/pkgs/by-name/st/steam-lancache-prefill/package.nix
@@ -5,18 +5,19 @@
   fetchFromGitHub,
   curl,
   jq,
+  nix-update-script,
   unzip,
 }:
 
 buildDotnetModule (finalAttrs: {
   pname = "steam-lancache-prefill";
-  version = "3.6.1";
+  version = "3.7.2";
 
   src = fetchFromGitHub {
     owner = "tpill90";
     repo = "steam-lancache-prefill";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2U0DIjdihlaqaIuzt0cUk0cc3CWL7ccvWoIdHWN5ilY=";
+    hash = "sha256-469AQCuqjjkWElRPea/78CHi1ZBYF7y7O7QxlJb/I48=";
     fetchSubmodules = true;
   };
 
@@ -40,6 +41,8 @@ buildDotnetModule (finalAttrs: {
     rm -rf $out/lib/steam-lancache-prefill/update.sh
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Automatically fills a Lancache with games from Steam";
     homepage = "https://github.com/tpill90/steam-lancache-prefill";
