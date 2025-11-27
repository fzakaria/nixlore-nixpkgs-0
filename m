From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] imv: add version check hook
Date: Thu, 27 Nov 2025 20:29:17 +0000
Message-ID: <465731.patch.2ab3e41514a8@nixpkgs.nixlore.dev>
In-Reply-To: <465731@nixpkgs.nixlore.dev>
References: <465731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465731/commits/2ab3e41514a8a3c24e42f7e7c9ff2a81299a8250
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/im/imv/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/im/imv/package.nix b/pkgs/by-name/im/imv/package.nix
index a371fc7b3e46..18d4da04410f 100644
--- a/pkgs/by-name/im/imv/package.nix
+++ b/pkgs/by-name/im/imv/package.nix
@@ -20,6 +20,7 @@
   wayland,
   wayland-protocols,
   wayland-scanner,
+  versionCheckHook,
   withBackends ? [
     "farbfeld"
     "libjxl"
@@ -136,6 +137,10 @@ stdenv.mkDerivation (finalAttrs: {
     cmocka
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-v";
+
   meta = {
     description = "Command line image viewer for tiling window managers";
     homepage = "https://sr.ht/~exec64/imv/";
