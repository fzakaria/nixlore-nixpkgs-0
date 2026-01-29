From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] heroic-unwrapped.legendary: 0.20.37 -> 0.20.39
Date: Thu, 29 Jan 2026 16:20:23 +0000
Message-ID: <485082.patch.57c5c7d8067a@nixpkgs.nixlore.dev>
In-Reply-To: <485082@nixpkgs.nixlore.dev>
References: <485082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485082/commits/57c5c7d8067ae600d51f72e8d4eec717d223e343
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heroic-unwrapped/legendary.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/he/heroic-unwrapped/legendary.nix b/pkgs/by-name/he/heroic-unwrapped/legendary.nix
index 9873941e60c4..ff6cd195c5d6 100644
--- a/pkgs/by-name/he/heroic-unwrapped/legendary.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/legendary.nix
@@ -5,18 +5,19 @@
   python3Packages,
 }:
 let
-  version = "0.20.37";
+  version = "0.20.39";
 in
 python3Packages.buildPythonApplication {
-  pname = "legendary-heroic";
   inherit version;
+  pname = "legendary-heroic";
   format = "pyproject";
 
   src = fetchFromGitHub {
+    inherit version;
     owner = "Heroic-Games-Launcher";
     repo = "legendary";
-    rev = version;
-    sha256 = "sha256-mOys7lOPrrzBUBMIM/JvKygFQ/qIGD68BDNigk5BCIo=";
+    tag = version;
+    hash = "sha256-2+9MRbwugBlBdZQQo6BUcLmwCqVdTAv9CZ+sPu5VAxY=";
   };
 
   build-system = with python3Packages; [
@@ -25,11 +26,14 @@ python3Packages.buildPythonApplication {
 
   dependencies = with python3Packages; [
     requests
+    requests-futures
     filelock
   ];
 
   pythonImportsCheck = [ "legendary" ];
 
+  passthru.updateScript = gitUpdater { };
+
   meta = {
     description = "Free and open-source Epic Games Launcher alternative";
     longDescription = ''
@@ -40,6 +44,4 @@ python3Packages.buildPythonApplication {
     maintainers = [ ];
     mainProgram = "legendary";
   };
-
-  passthru.updateScript = gitUpdater { };
 }
