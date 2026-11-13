From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskspooler: fix unreproducibility
Date: Fri, 13 Nov 2026 10:04:39 +0000
Message-ID: <587592.patch.05c64bab3686@nixpkgs.nixlore.dev>
In-Reply-To: <587592@nixpkgs.nixlore.dev>
References: <587592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587592/commits/05c64bab3686c346930fb4d3e653fae3349551e5
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The variable TS_SLOTS was initialized with nproc --all during build time which
leaked that value into the store. At the time of inspection the value was set to
92, because that's the core count of the Hydra machine where this was built.

In discussion with other contributors we decided against setting this at
runtime, but instead completely scrap the TS_SLOTS default, because no other
distribution that ships taskspooler sets this either.
---
 pkgs/by-name/ta/taskspooler/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/taskspooler/package.nix b/pkgs/by-name/ta/taskspooler/package.nix
index 1837be5c53e2..7dd06719cb8a 100644
--- a/pkgs/by-name/ta/taskspooler/package.nix
+++ b/pkgs/by-name/ta/taskspooler/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   makeWrapper,
   coreutils,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation {
@@ -22,10 +23,9 @@ stdenv.mkDerivation {
       --replace "PREFIX?=/usr/local" "PREFIX=$out"
   '';
 
-  postFixup = ''
-    wrapProgram $out/bin/ts \
-      --set-default TS_SLOTS "$(${coreutils}/bin/nproc --all)"
-  '';
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-V";
+  doInstallCheck = true;
 
   meta = {
     description = "Simple single node task scheduler";
