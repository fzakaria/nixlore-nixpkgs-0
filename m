From: "sotormd" <sotormd@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kloak: add nix-update-script
Date: Tue, 12 May 2026 09:33:15 +0000
Message-ID: <519315.patch.0d262156e9d1@nixpkgs.nixlore.dev>
In-Reply-To: <519315@nixpkgs.nixlore.dev>
References: <519315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519315/commits/0d262156e9d14b80db4e2d9dbeaa725665c4d14a
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/kloak/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/kl/kloak/package.nix b/pkgs/by-name/kl/kloak/package.nix
index 06e26d0c3fcb..d58fe93ae80a 100644
--- a/pkgs/by-name/kl/kloak/package.nix
+++ b/pkgs/by-name/kl/kloak/package.nix
@@ -12,6 +12,7 @@
   libinput,
   wayland,
   libxkbcommon,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -55,6 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Privacy tool for anonymizing keyboard and mouse use";
     homepage = "https://github.com/Whonix/kloak";
