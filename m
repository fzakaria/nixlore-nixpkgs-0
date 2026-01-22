From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] easysnap: add install hooks
Date: Thu, 22 Jan 2026 13:37:26 +0000
Message-ID: <482681.patch.569793d9e7c6@nixpkgs.nixlore.dev>
In-Reply-To: <482681@nixpkgs.nixlore.dev>
References: <482681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482681/commits/569793d9e7c695f8442445f640e6bb33ac6f62f4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/missing-phase-hooks.md
---
 pkgs/by-name/ea/easysnap/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ea/easysnap/package.nix b/pkgs/by-name/ea/easysnap/package.nix
index 3a27c2083a9e..f31f6d60f470 100644
--- a/pkgs/by-name/ea/easysnap/package.nix
+++ b/pkgs/by-name/ea/easysnap/package.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation {
   };
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     cp easysnap* $out/bin/
 
@@ -24,6 +26,8 @@ stdenv.mkDerivation {
       substituteInPlace $i \
         --replace-fail zfs ${lib.getExe zfs}
     done
+
+    runHook postInstall
   '';
 
   meta = {
