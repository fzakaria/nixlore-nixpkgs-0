From: "Connor Spear" <cspeardev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] Apply suggestions from code review
Date: Thu, 16 Oct 2025 01:24:45 +0000
Message-ID: <452440.patch.7be86ba4c179@nixpkgs.nixlore.dev>
In-Reply-To: <452440@nixpkgs.nixlore.dev>
References: <452440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452440/commits/7be86ba4c179983d2f12e7389638084d4d8a8628
X-GitHub-Login: cspeardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 .../vi/vintagestory-server/vintagestory-server.nix     | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix b/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix
index 9fc16d96e3da..a2a407366fc4 100644
--- a/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix
+++ b/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
   src = fetchurl {
     url =
       "https://cdn.vintagestory.at/gamefiles/stable/vs_server_linux-x64_${version}.tar.gz";
-    sha256 = "sha256-Js9l53S2156whJlV/D3m0id+lDerEfsQaMotWJ0sygM=";
+    hash = "sha256-Js9l53S2156whJlV/D3m0id+lDerEfsQaMotWJ0sygM=";
   };
 
   nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
@@ -21,11 +21,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     cp -r * $out/
 
-    cat <<EOF > $out/bin/vintagestory-server
-    #!/usr/bin/env bash
-    cd "$out"
-    exec dotnet VintagestoryServer.dll "\$@"
-    EOF
+    makeWrapper '${lib.getExe dotnet-runtime_8}' "$out/bin/vintagestory-server" ...
 
     chmod +x $out/bin/vintagestory-server
 
@@ -35,7 +31,7 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://vintagestory.at/";
     description =
       "Dedicated server for Vintage Story, an in-development indie sandbox game about innovation and exploration";
