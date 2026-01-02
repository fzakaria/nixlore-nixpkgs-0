From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpfr: fix cygwin build
Date: Fri, 02 Jan 2026 16:53:21 +0000
Message-ID: <476290.patch.d58a46a422b7@nixpkgs.nixlore.dev>
In-Reply-To: <476290@nixpkgs.nixlore.dev>
References: <476290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476290/commits/d58a46a422b731118aa42188ffdc39a9597bdcf4
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpfr/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpfr/package.nix b/pkgs/by-name/mp/mpfr/package.nix
index 7dc402720c8a..91199418e254 100644
--- a/pkgs/by-name/mp/mpfr/package.nix
+++ b/pkgs/by-name/mp/mpfr/package.nix
@@ -50,7 +50,8 @@ stdenv.mkDerivation rec {
       # Without this, the `tget_set_d128` test experiences a link
       # error due to missing `__dpd_trunctdkf`.
       "--disable-decimal-float"
-    ];
+    ]
+    ++ lib.optional stdenv.hostPlatform.isPE "LDFLAGS=-Wl,-no-undefined";
 
   doCheck = true; # not cross;
 
