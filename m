From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unixtools.more: fix name being more-more-less-679 on darwin
Date: Wed, 03 Dec 2025 01:51:22 +0000
Message-ID: <467347.patch.84bf900a5cf0@nixpkgs.nixlore.dev>
In-Reply-To: <467347@nixpkgs.nixlore.dev>
References: <467347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467347/commits/84bf900a5cf0352964e9fbde6e4a3d454e5fbbdf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a36ec3e6fa0d8f0fbccf8f28f2549df4613d8427)
---
 pkgs/top-level/unixtools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
index f0ed6b55dd36..58caab387c5c 100644
--- a/pkgs/top-level/unixtools.nix
+++ b/pkgs/top-level/unixtools.nix
@@ -71,7 +71,7 @@ let
 
   # more is unavailable in darwin
   # so we just use less
-  more_compat = runCommand "more-${pkgs.less.name}" { } ''
+  more_compat = runCommand pkgs.less.name { } ''
     mkdir -p $out/bin
     ln -s ${pkgs.less}/bin/less $out/bin/more
   '';
