From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yabai: remove Mach-O UUIDs
Date: Sun, 07 Jun 2026 23:39:35 +0000
Message-ID: <529326.patch.3e76a1b13ed2@nixpkgs.nixlore.dev>
In-Reply-To: <529326@nixpkgs.nixlore.dev>
References: <529326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529326/commits/3e76a1b13ed20dba86e306c3b8d20a82559bc0ff
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin ld emits LC_UUID by default. yabai also embeds the
scripting-addition payload and loader binaries into the final
executable, so UUIDs from those intermediate Mach-O files make rebuilds
differ.

Pass -Wl,-no_uuid through the existing clang substitution so the main
binary and embedded OSAX binaries are deterministic.
---
 pkgs/by-name/ya/yabai/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ya/yabai/package.nix b/pkgs/by-name/ya/yabai/package.nix
index d20e3750a533..13cf79193ff1 100644
--- a/pkgs/by-name/ya/yabai/package.nix
+++ b/pkgs/by-name/ya/yabai/package.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
         "-isystem ${lib.getDev cups}/include"
         "-F$(SDKROOT)/System/Library/Frameworks"
         "-L$(SDKROOT)/usr/lib"
+        "-Wl,-no_uuid"
       ];
     in
     ''
