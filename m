From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmux: fix darwin build
Date: Sun, 23 Aug 2026 03:53:12 +0000
Message-ID: <555604.patch.56d4d710bd0b@nixpkgs.nixlore.dev>
In-Reply-To: <555604@nixpkgs.nixlore.dev>
References: <555604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555604/commits/56d4d710bd0bc7bcf953f6616bdc3e48c21ec549
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://raw.githubusercontent.com/tmux/tmux/3.7c/CHANGES
> Build with jemalloc on macOS to avoid what appears to be a bug in calloc
---
 pkgs/by-name/tm/tmux/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tm/tmux/package.nix b/pkgs/by-name/tm/tmux/package.nix
index 38faf517cc89..adaa5db64dc6 100644
--- a/pkgs/by-name/tm/tmux/package.nix
+++ b/pkgs/by-name/tm/tmux/package.nix
@@ -8,6 +8,7 @@
   ncurses,
   pkg-config,
   runCommand,
+  jemalloc,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   systemdLibs,
   # broken on i686-linux https://github.com/tmux/tmux/issues/4597
@@ -49,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
     libevent
   ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ jemalloc ]
   ++ lib.optionals withSystemd [ systemdLibs ]
   ++ lib.optionals withUtf8proc [ utf8proc ]
   ++ lib.optionals withUtempter [ libutempter ];
@@ -57,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--sysconfdir=/etc"
     "--localstatedir=/var"
   ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "--enable-jemalloc" ]
   ++ lib.optionals withSystemd [ "--enable-systemd" ]
   ++ lib.optionals withSixel [ "--enable-sixel" ]
   ++ lib.optionals withUtempter [ "--enable-utempter" ]
