From: "novenary" <novenary@kwak.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vintagestory: use lib.meta.getExe
Date: Tue, 23 Dec 2025 11:12:49 +0000
Message-ID: <473548.patch.20f8f7251417@nixpkgs.nixlore.dev>
In-Reply-To: <473548@nixpkgs.nixlore.dev>
References: <473548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473548/commits/20f8f7251417fffbe4bb57296150c026dafc3d5a
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 3f9c83418be9..1a9d4374c728 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -88,12 +88,12 @@ stdenv.mkDerivation (finalAttrs: {
       runtimeLibs' = lib.strings.makeLibraryPath finalAttrs.runtimeLibs;
     in
     ''
-      makeWrapper ${dotnet-runtime_8}/bin/dotnet $out/bin/vintagestory \
+      makeWrapper ${lib.meta.getExe dotnet-runtime_8} $out/bin/vintagestory \
         --prefix LD_LIBRARY_PATH : "${runtimeLibs'}" \
         --set-default mesa_glthread true \
         --add-flags $out/share/vintagestory/Vintagestory.dll
 
-      makeWrapper ${dotnet-runtime_8}/bin/dotnet $out/bin/vintagestory-server \
+      makeWrapper ${lib.meta.getExe dotnet-runtime_8} $out/bin/vintagestory-server \
         --prefix LD_LIBRARY_PATH : "${runtimeLibs'}" \
         --set-default mesa_glthread true \
         --add-flags $out/share/vintagestory/VintagestoryServer.dll
