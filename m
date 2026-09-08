From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] woof-doom: modernize
Date: Tue, 08 Sep 2026 12:24:17 +0000
Message-ID: <561240.patch.e3ab1f9fb400@nixpkgs.nixlore.dev>
In-Reply-To: <561240@nixpkgs.nixlore.dev>
References: <561240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561240/commits/e3ab1f9fb4005254a56971b58542542387738e17
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woof-doom/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wo/woof-doom/package.nix b/pkgs/by-name/wo/woof-doom/package.nix
index 3ddbec25544f..8281f62602c5 100644
--- a/pkgs/by-name/wo/woof-doom/package.nix
+++ b/pkgs/by-name/wo/woof-doom/package.nix
@@ -17,6 +17,7 @@
   yyjson,
   discord-rpc,
   nix-update-script,
+  versionCheckHook,
   withDiscordRpc ? true,
 }:
 
@@ -53,12 +54,16 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withDiscordRpc discord-rpc;
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   cmakeFlags = [
     (lib.cmakeBool "WITH_DISCORD_RPC" withDiscordRpc)
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
