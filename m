From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdb: fix build on clang
Date: Mon, 02 Feb 2026 17:20:23 +0000
Message-ID: <486335.patch.c5881dd4e2f5@nixpkgs.nixlore.dev>
In-Reply-To: <486335@nixpkgs.nixlore.dev>
References: <486335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486335/commits/c5881dd4e2f5e46df34b1a2bdf9409504168991b
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gd/gdb/package.nix b/pkgs/by-name/gd/gdb/package.nix
index 8b1d613b8043..f0fc625aff49 100644
--- a/pkgs/by-name/gd/gdb/package.nix
+++ b/pkgs/by-name/gd/gdb/package.nix
@@ -159,7 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
     # subset of the platform description.
     "--program-prefix=${targetPrefix}"
 
-    (enableFeature true "werror")
+    (enableFeature false "werror")
     (enableFeature true "64-bit-bfd")
     (enableFeature false "install-libbfd")
     (enableFeature withTui "tui")
