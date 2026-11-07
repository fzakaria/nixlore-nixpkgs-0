From: "Adrian Gierakowski" <agierakowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaper: fix segfault on startup with patchelf 0.19
Date: Sat, 07 Nov 2026 11:35:11 +0000
Message-ID: <584391.patch.ca1b402c0c8b@nixpkgs.nixlore.dev>
In-Reply-To: <584391@nixpkgs.nixlore.dev>
References: <584391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584391/commits/ca1b402c0c8b61361af53e49f612267446146f2d
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With patchelf 0.19's default 4 KiB page alignment, patching reaper's RPATH relocates the .dynamic section into the read-only text segment, causing ld-linux-x86-64.so.2 to segfault in dl_main on startup. Setting --page-size 65536 preserves the writable segment layout.
---
 pkgs/by-name/re/reaper/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/re/reaper/package.nix b/pkgs/by-name/re/reaper/package.nix
index 9f422de415e2..cc841c83e034 100644
--- a/pkgs/by-name/re/reaper/package.nix
+++ b/pkgs/by-name/re/reaper/package.nix
@@ -86,6 +86,12 @@ stdenv.mkDerivation (finalAttrs: {
   dontBuild = true;
   dontStrip = true;
 
+  # patchelf 0.19 makes reaper segfault with the default 4 KiB page size
+  patchelfFlags = [
+    "--page-size"
+    "65536"
+  ];
+
   installPhase =
     if stdenv.hostPlatform.isDarwin then
       ''
