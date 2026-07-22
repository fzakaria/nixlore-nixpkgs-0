From: "Marvin Preuss" <marvin@xsteadfastx.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] makemkv: fetch sources over https
Date: Wed, 22 Jul 2026 18:48:36 +0000
Message-ID: <544639.patch.ddbd0a565f06@nixpkgs.nixlore.dev>
In-Reply-To: <544639@nixpkgs.nixlore.dev>
References: <544639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544639/commits/ddbd0a565f0624d1f0c536a8210f4518c1bfb8fb
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

www.makemkv.com now returns HTTP 403 for plain-http download requests and
serves the tarballs only over https. Every mirror URL in the derivation used
http://, so the fixed-output derivation failed to fetch its sources and the
build broke for everyone. The tarballs and their content hashes are unchanged
over https, so only the URL scheme needs updating.

Assisted-by: Claude Code (Claude Opus 4.8)
(cherry picked from commit a3a26de1bbbd6d20e53264ffca465c649676d3e0)
---
 pkgs/by-name/ma/makemkv/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/makemkv/package.nix b/pkgs/by-name/ma/makemkv/package.nix
index b424ee120797..e7f0c0fe099d 100644
--- a/pkgs/by-name/ma/makemkv/package.nix
+++ b/pkgs/by-name/ma/makemkv/package.nix
@@ -24,15 +24,15 @@ stdenv.mkDerivation (
     # Using two URLs as the first one will break as soon as a new version is released
     srcs.bin = fetchurl {
       urls = [
-        "http://www.makemkv.com/download/makemkv-bin-${version}.tar.gz"
-        "http://www.makemkv.com/download/old/makemkv-bin-${version}.tar.gz"
+        "https://www.makemkv.com/download/makemkv-bin-${version}.tar.gz"
+        "https://www.makemkv.com/download/old/makemkv-bin-${version}.tar.gz"
       ];
       hash = "sha256-zuVt4LqlUxq+0WvYYnQtMI13K0q02uFu6GW/dPBKFgg=";
     };
     srcs.oss = fetchurl {
       urls = [
-        "http://www.makemkv.com/download/makemkv-oss-${version}.tar.gz"
-        "http://www.makemkv.com/download/old/makemkv-oss-${version}.tar.gz"
+        "https://www.makemkv.com/download/makemkv-oss-${version}.tar.gz"
+        "https://www.makemkv.com/download/old/makemkv-oss-${version}.tar.gz"
       ];
       hash = "sha256-hZAGNkjULsKpWLdFc9cCLw9MM05OT+fdU7cMbnSLpFM=";
     };
