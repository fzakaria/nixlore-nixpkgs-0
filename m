From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] stdenv: linux: inherit autoconf269 at stage2/stage3
Date: Thu, 14 May 2026 00:40:41 +0000
Message-ID: <519965.patch.f40b936a8643@nixpkgs.nixlore.dev>
In-Reply-To: <519965@nixpkgs.nixlore.dev>
References: <519965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519965/commits/f40b936a8643c4f9b7a178e2fc231c45579fd630
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

autoconf269 was being rebuilt at stages 2 and 3. It is used only as a
native build input (to regenerate `configure` scripts in autotools-using
packages); its outputs never appear in the final stdenv's runtime closure.

Inheriting it from prevStage at stage2 and stage3 collapses 2 -> 1 build.

Build-only dependency, safe with respect to the `disallowedRequisites`
check on the final stdenv-linux.
---
 pkgs/stdenv/linux/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 61b4a996b03e..e9116d03be92 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -459,6 +459,7 @@ in
           texinfo
           which
           nukeReferences
+          autoconf269
           ;
 
         # Avoids infinite recursion, as this is in the build-time dependencies of libc.
@@ -568,6 +569,7 @@ in
             libunistring
             libxcrypt
             nukeReferences
+            autoconf269
             ;
           # We build a special copy of libgmp which doesn't use libstdc++, because
           # xgcc++'s libstdc++ references the bootstrap-files (which is what
