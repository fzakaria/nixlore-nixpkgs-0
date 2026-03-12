From: "Andres Vargas" <zodman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nimlsp: 0.4.6 -> 0-unstable-09-02-2026
Date: Thu, 12 Mar 2026 02:01:40 +0000
Message-ID: <499120.patch.4f5ffa5323c7@nixpkgs.nixlore.dev>
In-Reply-To: <499120@nixpkgs.nixlore.dev>
References: <499120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499120/commits/4f5ffa5323c7fc3df889dfa95a7f03403c3a677e
X-GitHub-Login: zodman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimlsp/package.nix | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ni/nimlsp/package.nix b/pkgs/by-name/ni/nimlsp/package.nix
index 1e01f33bb859..79f948c2dbfc 100644
--- a/pkgs/by-name/ni/nimlsp/package.nix
+++ b/pkgs/by-name/ni/nimlsp/package.nix
@@ -3,25 +3,18 @@
   buildNimPackage,
   fetchFromGitHub,
   srcOnly,
-  nim-2_0,
-  nim-unwrapped-2_0,
+  nim,
+  nim-unwrapped,
 }:
-
-let
-  buildNimPackage' = buildNimPackage.override {
-    # Do not build with Nim-2.2.x.
-    nim2 = nim-2_0;
-  };
-in
-buildNimPackage' (finalAttrs: {
+buildNimPackage {
   pname = "nimlsp";
-  version = "0.4.6";
+  version = "0-unstable-09-02-2026";
 
   src = fetchFromGitHub {
     owner = "PMunch";
     repo = "nimlsp";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-MCtpCx8jMQp0VXuMowh69d1DQreU5cDftBf0lww7PUM=";
+    rev = "5fa2846f04600c2cf1173625976e037389db4489";
+    hash = "sha256-lpOhlKWbHej0OATdqnCA0Dv7S89v76wRMNwuTVsH4nw=";
   };
 
   lockFile = ./lock.json;
@@ -40,7 +33,7 @@ buildNimPackage' (finalAttrs: {
 
   nimFlags = [
     "--threads:on"
-    "-d:explicitSourcePath=${srcOnly nim-unwrapped-2_0}"
+    "-d:explicitSourcePath=${srcOnly nim-unwrapped}"
     "-d:tempDir=/tmp"
   ];
 
@@ -58,6 +51,9 @@ buildNimPackage' (finalAttrs: {
     homepage = "https://github.com/PMunch/nimlsp";
     license = lib.licenses.mit;
     mainProgram = "nimlsp";
-    maintainers = with lib.maintainers; [ xtrayambak ];
+    maintainers = with lib.maintainers; [
+      xtrayambak
+      zodman
+    ];
   };
-})
+}
