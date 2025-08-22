From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libiconv: switch back to stdenv.cc.libc for freebsd
Date: Fri, 22 Aug 2025 00:29:47 +0000
Message-ID: <435725.patch.f6d2f336943d@nixpkgs.nixlore.dev>
In-Reply-To: <435725@nixpkgs.nixlore.dev>
References: <435725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435725/commits/f6d2f336943d997d8d92bbc290719b475b129acb
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

partially reverts 1c6586455c5c21ad97cee4f38611959ea40f21bb
---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3072866de458..24e19374d1af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8433,12 +8433,13 @@ with pkgs;
         "musl"
         "nblibc"
         "wasilibc"
-        "fblibc"
       ]
     then
       libcIconv pkgs.libc
     else if stdenv.hostPlatform.isDarwin then
       darwin.libiconv
+    else if stdenv.hostPlatform.isFreeBSD then
+      libcIconv (if stdenv.hostPlatform != stdenv.buildPlatform then libc else stdenv.cc.libc)
     else
       libiconvReal;
 
