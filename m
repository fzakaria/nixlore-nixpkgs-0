From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] undollar: 1.0.0-unstable-2018-09-14 -> 0-unstable-2018-09-14
Date: Mon, 24 Nov 2025 23:33:27 +0000
Message-ID: <464739.patch.ebb1495bc3f6@nixpkgs.nixlore.dev>
In-Reply-To: <464739@nixpkgs.nixlore.dev>
References: <464739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464739/commits/ebb1495bc3f6727cd46496ae1566a1d389bd6055
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update and add updateScript
---
 pkgs/by-name/un/undollar/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/undollar/package.nix b/pkgs/by-name/un/undollar/package.nix
index 861ec6490ef6..c356f3f6d2d9 100644
--- a/pkgs/by-name/un/undollar/package.nix
+++ b/pkgs/by-name/un/undollar/package.nix
@@ -3,11 +3,12 @@
   fetchFromGitHub,
   stdenvNoCC,
   nodejs,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "undollar";
-  version = "1.0.0-unstable-2018-09-14";
+  version = "0-unstable-2018-09-14";
 
   src = fetchFromGitHub {
     owner = "xtyrrell";
@@ -26,6 +27,8 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "Eat the dollar sign in the command you just pasted into your terminal";
     mainProgram = "$";
