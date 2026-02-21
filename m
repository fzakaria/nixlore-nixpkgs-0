From: "Nivayu" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nn: fix build with gcc15
Date: Sat, 21 Feb 2026 15:05:36 +0000
Message-ID: <492802.patch.ef673c353ec3@nixpkgs.nixlore.dev>
In-Reply-To: <492802@nixpkgs.nixlore.dev>
References: <492802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492802/commits/ef673c353ec3a0ff0f8271d71ad51accae161199
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nn/nn/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/nn/nn/package.nix b/pkgs/by-name/nn/nn/package.nix
index 792890e5c422..72fa1e817abc 100644
--- a/pkgs/by-name/nn/nn/package.nix
+++ b/pkgs/by-name/nn/nn/package.nix
@@ -17,6 +17,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/nn";
 
+  # fixes:
+  # triangle.c: In function 'triangulate':
+  # triangle.c:15619:1: error: number of arguments doesn't match prototype
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
