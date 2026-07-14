From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] telegram-desktop: drop clang from nativeBuildInputs
Date: Tue, 14 Jul 2026 20:02:45 +0000
Message-ID: <541925.patch.7a1e08848272@nixpkgs.nixlore.dev>
In-Reply-To: <541925@nixpkgs.nixlore.dev>
References: <541925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541925/commits/7a1e08848272dd812f13545fcf12fa6f7cfd3066
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no bundled libdispatch anymore, and older forks will gracefully fallback to QThreadPool impl
---
 .../instant-messengers/telegram/telegram-desktop/unwrapped.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index a5940b8baaa3..28f9d449db8f 100644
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
@@ -65,8 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     qtshadertools
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    # to build bundled libdispatch
-    clang
     gobject-introspection
   ]
   # Work around ld64's libc++ hardening issue causing Trace/BPT trap: 5
