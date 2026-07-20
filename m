From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/24] telegram-desktop: drop clang from nativeBuildInputs
Date: Mon, 20 Jul 2026 18:14:05 +0000
Message-ID: <543925.patch.03626b80c430@nixpkgs.nixlore.dev>
In-Reply-To: <543925@nixpkgs.nixlore.dev>
References: <543925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543925/commits/03626b80c430cc0640d2ba7cd380ae9a9098b8b8
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no bundled libdispatch anymore, and older forks will gracefully fallback to QThreadPool impl

(cherry picked from commit 7a1e08848272dd812f13545fcf12fa6f7cfd3066)
---
 .../instant-messengers/telegram/telegram-desktop/unwrapped.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index cd016226bb1c..ca2ac9e5ab39 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -6,7 +6,6 @@
   pkg-config,
   cmake,
   ninja,
-  clang,
   python3,
   qtshadertools,
   tdlib,
@@ -66,8 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
     qtshadertools
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    # to build bundled libdispatch
-    clang
     gobject-introspection
   ];
 
