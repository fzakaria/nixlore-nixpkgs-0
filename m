From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gpm: Fix build with gcc=15
Date: Mon, 18 Aug 2025 12:56:47 +0000
Message-ID: <434728.patch.ecea3c1bceb8@nixpkgs.nixlore.dev>
In-Reply-To: <434728@nixpkgs.nixlore.dev>
References: <434728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434728/commits/ecea3c1bceb89911c86263fb731f3511d01d89fa
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/gpm/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/gpm/default.nix b/pkgs/servers/gpm/default.nix
index 85bb78fcb89b..9a83d607c4c3 100644
--- a/pkgs/servers/gpm/default.nix
+++ b/pkgs/servers/gpm/default.nix
@@ -64,6 +64,9 @@ stdenv.mkDerivation {
     "--sysconfdir=/etc"
     "--localstatedir=/var"
     (if withNcurses then "--with-curses" else "--without-curses")
+    # The code won't compile in c23 mode.
+    # https://gcc.gnu.org/gcc-15/porting_to.html#c23-fn-decls-without-parameters
+    "CFLAGS=-std=gnu17"
   ];
 
   enableParallelBuilding = true;
