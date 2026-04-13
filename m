From: "Kajus Naujokaitis" <kajusn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-user-dirs: re-enable xdg autostart
Date: Mon, 13 Apr 2026 17:20:20 +0000
Message-ID: <509635.patch.72fd9c167c69@nixpkgs.nixlore.dev>
In-Reply-To: <509635@nixpkgs.nixlore.dev>
References: <509635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509635/commits/72fd9c167c694817798d04cf1ac6ce5713532a5d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d605abb1c380fcd0b004f8df2767500a35bb3259)
---
 pkgs/by-name/xd/xdg-user-dirs/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xd/xdg-user-dirs/package.nix b/pkgs/by-name/xd/xdg-user-dirs/package.nix
index c0423a044442..772c5873fa04 100644
--- a/pkgs/by-name/xd/xdg-user-dirs/package.nix
+++ b/pkgs/by-name/xd/xdg-user-dirs/package.nix
@@ -46,6 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace "$out/lib/systemd/user/xdg-user-dirs.service" \
       --replace-fail "/usr/bin/xdg-user-dirs-update" "$out/bin/xdg-user-dirs-update"
+
+    # Autostart, because the installed service is never explicitly enabled in NixOS
+    substituteInPlace "$out/etc/xdg/autostart/xdg-user-dirs.desktop" \
+      --replace-fail "X-systemd-skip=true" "X-systemd-skip=false"
   '';
 
   meta = {
