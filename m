From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame2010: fix loading games
Date: Thu, 12 Nov 2026 12:49:35 +0000
Message-ID: <587183.patch.1167c22cb201@nixpkgs.nixlore.dev>
In-Reply-To: <587183@nixpkgs.nixlore.dev>
References: <587183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587183/commits/1167c22cb20177fcbf07d5fc3943a5ccba401a50
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MAME 0.139 relies on auto_alloc_clear and friends zeroing memory before
placement new to initialize objects. GCC treats that memset as a dead
store and removes it, leaving e.g. input port settings uninitialized:
loading any game failed MAME's validity checks and then segfaulted.
Build with -fno-lifetime-dse to keep the memset.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libretroPackages/cores/mame2010.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2010.nix b/pkgs/by-name/li/libretroPackages/cores/mame2010.nix
index 5742d2d711e4..0eef0eab8aae 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2010.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2010.nix
@@ -23,6 +23,11 @@ mkLibretroCore {
     "FORCE_DRC_C_BACKEND=1"
   ];
 
+  # MAME zeroes memory before placement new (auto_alloc_clear and friends)
+  # to initialize objects, which GCC otherwise optimizes away, leaving e.g.
+  # input port settings uninitialized so that games fail validity checks
+  env.NIX_CFLAGS_COMPILE = "-fno-lifetime-dse";
+
   meta = {
     description = "Port of MAME ~2010 to libretro, compatible with MAME 0.139 sets";
     homepage = "https://github.com/libretro/mame2010-libretro";
