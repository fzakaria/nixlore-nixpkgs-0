From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exatorrent: fix build with gcc15
Date: Sat, 03 Jan 2026 14:38:46 +0000
Message-ID: <476612.patch.d116c4ddfbf4@nixpkgs.nixlore.dev>
In-Reply-To: <476612@nixpkgs.nixlore.dev>
References: <476612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476612/commits/d116c4ddfbf4ae13be355a1285bc8beaed6ae2ba
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exatorrent/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ex/exatorrent/package.nix b/pkgs/by-name/ex/exatorrent/package.nix
index e9b3be4104b9..0893501f2a9d 100644
--- a/pkgs/by-name/ex/exatorrent/package.nix
+++ b/pkgs/by-name/ex/exatorrent/package.nix
@@ -63,6 +63,11 @@ buildGoModule (finalAttrs: {
     "-extldflags '-static'"
   ];
 
+  # Fix build with GCC 15
+  # from vendor/github.com/anacrolix/go-libutp/callbacks.go:4:
+  # ./utp_types.h:120:15: error: two or more data types in declaration specifiers
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   buildInputs = lib.optionals stdenv.hostPlatform.isGnu [
     stdenv.cc.libc.static
   ];
