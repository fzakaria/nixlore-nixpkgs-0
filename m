From: "Connor" <cspear1994@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] Change copy location of extracted contents
Date: Thu, 16 Oct 2025 01:24:57 +0000
Message-ID: <452440.patch.2f18b541aa1d@nixpkgs.nixlore.dev>
In-Reply-To: <452440@nixpkgs.nixlore.dev>
References: <452440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452440/commits/2f18b541aa1d71142d8964b392f8e858ecd42e57
X-GitHub-Login: cspeardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory-server/package.nix b/pkgs/by-name/vi/vintagestory-server/package.nix
index 9abf3651b2e1..316c45a85b11 100644
--- a/pkgs/by-name/vi/vintagestory-server/package.nix
+++ b/pkgs/by-name/vi/vintagestory-server/package.nix
@@ -24,11 +24,11 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
-    cp -r * $out/
+    mkdir -p $out/bin $out/share/vintagestory
+    cp -r * $out/share/vintagestory/
 
     makeWrapper '${lib.getExe dotnet-runtime_8}' "$out/bin/${meta.mainProgram}" \
-      --add-flags "$out/VintagestoryServer.dll"
+      --add-flags "$out/share/vintagestory/VintagestoryServer.dll"
 
     runHook postInstall
   '';
