From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfs-utils: remove unused tcp-wrappers dependency
Date: Fri, 28 Nov 2025 16:36:26 +0000
Message-ID: <465984.patch.e8bc927d6cb2@nixpkgs.nixlore.dev>
In-Reply-To: <465984@nixpkgs.nixlore.dev>
References: <465984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465984/commits/e8bc927d6cb24debe23c163837dab3e7ee48e461
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nfs-utils _can_ be built with tcp-wrappers support, but this is disabled
by default and needs a `--with-tcp-wrappers` configure flag to be
enabled.

Since we never noticed this was not supported, and tcp-wrappers is
unmaintained in nixpkgs (as is nfs-utils), I think we should just not
include this support for now.
---
 pkgs/by-name/nf/nfs-utils/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/nf/nfs-utils/package.nix b/pkgs/by-name/nf/nfs-utils/package.nix
index 25b66292cc63..9ed8f60f49ad 100644
--- a/pkgs/by-name/nf/nfs-utils/package.nix
+++ b/pkgs/by-name/nf/nfs-utils/package.nix
@@ -16,7 +16,6 @@
   lvm2,
   systemd,
   coreutils,
-  tcp_wrappers,
   python3,
   buildPackages,
   nixosTests,
@@ -71,7 +70,6 @@ stdenv.mkDerivation rec {
     libuuid
     keyutils
     libkrb5
-    tcp_wrappers
     libxml2
   ]
   ++ lib.optional enablePython python3
