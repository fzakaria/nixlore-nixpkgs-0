From: "David Mkhitaryan" <davtot111@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] legcord: fix app wmclass
Date: Sun, 03 May 2026 17:47:39 +0000
Message-ID: <516171.patch.30aa193a563e@nixpkgs.nixlore.dev>
In-Reply-To: <516171@nixpkgs.nixlore.dev>
References: <516171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516171/commits/30aa193a563ebaef64c14ffb3cfc4c5d44b584fd
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/legcord/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/le/legcord/package.nix b/pkgs/by-name/le/legcord/package.nix
index 7cb1c674808d..ecf9979aac6d 100644
--- a/pkgs/by-name/le/legcord/package.nix
+++ b/pkgs/by-name/le/legcord/package.nix
@@ -14,6 +14,8 @@
   pipewire,
   libpulseaudio,
   nix-update-script,
+  jq,
+  moreutils,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "legcord";
@@ -37,6 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
     # legcord uses venmic, which is a shipped as a prebuilt node module
     # and needs to be patched
     autoPatchelfHook
+    jq
+    moreutils
   ];
 
   buildInputs = [
@@ -55,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
+    jq '.desktopName = "Legcord"' package.json | sponge package.json
     pnpm build
 
     # Replicating the build step to copy venmic from the vendored node module manually,
