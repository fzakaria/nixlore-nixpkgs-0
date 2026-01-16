From: "Kevin Stone" <kevinastone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siege: fix build with clang
Date: Fri, 16 Jan 2026 17:42:49 +0000
Message-ID: <480760.patch.2981125ebaf8@nixpkgs.nixlore.dev>
In-Reply-To: <480760@nixpkgs.nixlore.dev>
References: <480760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480760/commits/2981125ebaf841b2fc0ff4c3d9071724dda5f6be
X-GitHub-Login: kevinastone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build was failing on systems using clang due to an integer conversion warning being treated as an error.
Followed a similar fix in the hombrew formula to unbreak.

Fixes: #286775
---
 pkgs/by-name/si/siege/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/si/siege/package.nix b/pkgs/by-name/si/siege/package.nix
index c45f19b4d2db..c3e5901b6477 100644
--- a/pkgs/by-name/si/siege/package.nix
+++ b/pkgs/by-name/si/siege/package.nix
@@ -33,6 +33,9 @@ stdenv.mkDerivation rec {
     "--with-zlib=${zlib.dev}"
   ];
 
+  # Borrowed solution from homebrew: https://github.com/Homebrew/homebrew-core/blob/1c7c95183c0984a84b1680422afab6578c300a27/Formula/s/siege.rb#L31
+  CFLAGS = lib.optionalString stdenv.cc.isClang "-Wno-int-conversion";
+
   meta = {
     description = "HTTP load tester";
     homepage = "https://www.joedog.org/siege-home/";
