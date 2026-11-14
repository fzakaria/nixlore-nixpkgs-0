From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] hayabusa-sec: fix build with system libgit2
Date: Sat, 14 Nov 2026 01:42:53 +0000
Message-ID: <587931.patch.39a08a0e6199@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/39a08a0e6199350c733012bf2df09f688427c957
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cause: cargoSetupHook sets LIBGIT2_NO_VENDOR=1 since #537108, but libgit2 is not in buildInputs, so the libgit2-sys build script finds no system libgit2 and aborts.

Fix: Add libgit2 to buildInputs.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/ha/hayabusa-sec/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
index 5f2e53c16f62..300987228a5c 100644
--- a/pkgs/by-name/ha/hayabusa-sec/package.nix
+++ b/pkgs/by-name/ha/hayabusa-sec/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   nix-update-script,
   pkg-config,
+  libgit2,
   openssl,
   rust-jemalloc-sys,
 }:
@@ -30,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    libgit2
     openssl
     rust-jemalloc-sys # transitive dependency via the hayabusa-evtx crate
   ];
