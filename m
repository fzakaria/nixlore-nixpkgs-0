From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tcpcrypt: adjust CC flags to circumvent typecast bug
Date: Thu, 10 Sep 2026 12:35:28 +0000
Message-ID: <561903.patch.2da8abdabb70@nixpkgs.nixlore.dev>
In-Reply-To: <561903@nixpkgs.nixlore.dev>
References: <561903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561903/commits/2da8abdabb7078c4b3fe58cc0eee23e223f211da
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcpcrypt/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/tc/tcpcrypt/package.nix b/pkgs/by-name/tc/tcpcrypt/package.nix
index 3508dbc4f78b..810c63115c7a 100644
--- a/pkgs/by-name/tc/tcpcrypt/package.nix
+++ b/pkgs/by-name/tc/tcpcrypt/package.nix
@@ -41,6 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
     libnetfilter_queue
   ];
 
+  # https://github.com/sorbo/tcpcrypt/blob/b2673e88570d3370e6b37698f58d5ee9bb116d8d/user/src/checksum.c#L64
+  #
+  # in_cksum() casts a `struct tcp_ph` through `unsigned short *`, so with
+  # strict aliasing and optimization enabled, GCC breaks the program.
+  env.CFLAGS = "-O2 -fno-strict-aliasing";
+
   enableParallelBuilding = true;
 
   meta = {
