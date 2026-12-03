From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] olympus-unwrapped: 26.11.14.04 -> 26.12.01.03
Date: Thu, 03 Dec 2026 11:11:59 +0000
Message-ID: <597032.patch.4eb80beb93c9@nixpkgs.nixlore.dev>
In-Reply-To: <597032@nixpkgs.nixlore.dev>
References: <597032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597032/commits/4eb80beb93c929c153e9eafa533ba75d65715d44
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index 1a33dc54c3c8..ffe39f3b090f 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -22,9 +22,10 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "26.11.14.04";
-  buildId = "6004"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "da6c1e3cfbbe7d804343e46a5a8b831dc0deba2f";
+  version = "26.12.01.03";
+  buildId = "6031"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "5004e667c4a513073f0e3b3eb869f7664c57587f";
+  fullVersion = "${version}-nixos-${buildId}-${builtins.substring 0 5 rev}";
 in
 buildDotnetModule {
   pname = "olympus-unwrapped";
@@ -37,7 +38,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-8exHMbz/Py3q2sOVc7JySosrUukQgZKzwXFVS1HfVn8=";
+    hash = "sha256-Y7SRk9eHdsprkDDjllvdfkeSLYjHBPmEk0VIpcbEb6E=";
   };
 
   nativeBuildInputs = [
@@ -49,9 +50,12 @@ buildDotnetModule {
   executables = [ ];
   installPath = "${placeholder "out"}/lib/olympus/sharp";
 
-  # See the 'Dist: Update src/version.txt' step in azure-pipelines.yml from upstream.
+  # See the steps that replace 'SECRET DEV VERSION' and update src/version.txt
+  # in azure-pipelines.yml from upstream.
   preConfigure = ''
-    echo ${version}-nixos-${buildId}-${builtins.substring 0 5 rev} > src/version.txt
+    substituteInPlace sharp/Program.cs \
+      --replace-fail "SECRET DEV VERSION" "${fullVersion}"
+    echo ${fullVersion} > src/version.txt
   '';
 
   # The script find-love is hacked to use love from nixpkgs.
