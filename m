From: "deathbymanatee" <rboudrx4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labwc: make systemd dependency optional
Date: Mon, 08 Jun 2026 15:59:17 +0000
Message-ID: <529579.patch.662a23d7dd30@nixpkgs.nixlore.dev>
In-Reply-To: <529579@nixpkgs.nixlore.dev>
References: <529579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529579/commits/662a23d7dd3034e7c454c71c035162cb4436adc4
X-GitHub-Login: deathbymanatee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labwc/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/labwc/package.nix b/pkgs/by-name/la/labwc/package.nix
index 6c9a6a2dc2a1..8215b985ea11 100644
--- a/pkgs/by-name/la/labwc/package.nix
+++ b/pkgs/by-name/la/labwc/package.nix
@@ -25,6 +25,8 @@
   wlroots_0_20,
   libxcb-wm,
   xwayland,
+
+  enableSystemd ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -80,7 +82,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  mesonFlags = [ (lib.mesonEnable "xwayland" true) ];
+  mesonFlags = [
+    (lib.mesonEnable "xwayland" true)
+    (lib.mesonEnable "systemd-session" enableSystemd)
+  ];
 
   strictDeps = true;
 
