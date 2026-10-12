From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pidginPackages.purple-plugin-pack: fix build with GCC 16
Date: Mon, 12 Oct 2026 20:43:29 +0000
Message-ID: <573361.patch.eaa3c9bb10eb@nixpkgs.nixlore.dev>
In-Reply-To: <573361@nixpkgs.nixlore.dev>
References: <573361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573361/commits/eaa3c9bb10ebef3be5a6ca4da2054ab8568c08b4
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libpurple declares PurpleCallback as `void (*)()`, which takes no
arguments in C23, the GCC 16 default. Build with -std=gnu17.

Assisted-by: claude-opus-5-5
---
 .../pidgin/pidgin-plugins/purple-plugin-pack/default.nix      | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-plugin-pack/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-plugin-pack/default.nix
index 3379e750437c..2a5ef10b1468 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-plugin-pack/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-plugin-pack/default.nix
@@ -33,6 +33,10 @@ stdenv.mkDerivation {
     pidgin
   ];
 
+  # libpurple's PurpleCallback is declared as `void (*)()`, which takes no arguments in
+  # C23 (GCC 16 default), so passing callbacks with arguments fails to compile
+  mesonFlags = [ "-Dc_std=gnu17" ];
+
   meta = {
     homepage = "https://keep.imfreedom.org/pidgin/purple-plugin-pack";
     description = "Collection of plugins for purple-based clients such as Pidgin";
