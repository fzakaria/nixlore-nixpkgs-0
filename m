From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woof-doom: 15.2.0 -> 15.3.0
Date: Mon, 03 Nov 2025 03:28:46 +0000
Message-ID: <457971.patch.3d61c439ba76@nixpkgs.nixlore.dev>
In-Reply-To: <457971@nixpkgs.nixlore.dev>
References: <457971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457971/commits/3d61c439ba76d9598ffa1650363ab66979073f3e
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woof-doom/package.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wo/woof-doom/package.nix b/pkgs/by-name/wo/woof-doom/package.nix
index 1464deb534c3..1865edf505af 100644
--- a/pkgs/by-name/wo/woof-doom/package.nix
+++ b/pkgs/by-name/wo/woof-doom/package.nix
@@ -13,18 +13,20 @@
   libebur128,
   python3,
   yyjson,
+  discord-rpc,
   nix-update-script,
+  withDiscordRpc ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "woof-doom";
-  version = "15.2.0";
+  version = "15.3.0";
 
   src = fetchFromGitHub {
     owner = "fabiangreffrath";
     repo = "woof";
-    rev = "woof_${finalAttrs.version}";
-    hash = "sha256-U1JxdWKSIbIbPMipnjY2SJ5lOP9AFMLNjyplK0mFhxE=";
+    tag = "woof_${finalAttrs.version}";
+    hash = "sha256-G9exAJivfZnT2eWQhFYT8ZVRUU1QT0VAZF1CDCXmJ04=";
   };
 
   nativeBuildInputs = [
@@ -35,24 +37,33 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     SDL2
     SDL2_net
-    alsa-lib
     fluidsynth
     libsndfile
     libxmp
     libebur128
     openal
     yyjson
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+  ]
+  ++ lib.optional withDiscordRpc discord-rpc;
+
+  strictDeps = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "WITH_DISCORD_RPC" withDiscordRpc)
   ];
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Woof! is a continuation of the Boom/MBF bloodline of Doom source ports";
+    description = "Doom source port based on Boom/MBF";
     homepage = "https://github.com/fabiangreffrath/woof";
     changelog = "https://github.com/fabiangreffrath/woof/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ keenanweaver ];
     mainProgram = "woof";
-    platforms = with lib.platforms; darwin ++ linux ++ windows;
+    platforms = lib.platforms.unix;
   };
 })
