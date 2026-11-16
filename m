From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: only add libstdc++ to the fhsenv, not all of gcc
Date: Mon, 16 Nov 2026 12:36:20 +0000
Message-ID: <588991.patch.22b6229c8377@nixpkgs.nixlore.dev>
In-Reply-To: <588991@nixpkgs.nixlore.dev>
References: <588991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588991/commits/22b6229c837735bc6c2e50ac9d4bcd736783297e
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discord/linux.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/discord/linux.nix b/pkgs/by-name/di/discord/linux.nix
index a205420770b2..c7fa52ab5a85 100644
--- a/pkgs/by-name/di/discord/linux.nix
+++ b/pkgs/by-name/di/discord/linux.nix
@@ -140,7 +140,7 @@ let
         wayland
         ;
 
-      inherit (pkgs.stdenv.cc) cc;
+      cc = lib.getLib pkgs.stdenv.cc.cc;
     })
     ++ lib.optionals withTTS [ pkgs.speechd-minimal ]
     # nss is intentionally NOT in libPath: it would leak via LD_LIBRARY_PATH
