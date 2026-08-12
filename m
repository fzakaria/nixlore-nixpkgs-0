From: "Mike cm" <mikecmcleod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] textadept: tweek buildInputs
Date: Wed, 12 Aug 2026 17:13:30 +0000
Message-ID: <551954.patch.11fe71cb9ba7@nixpkgs.nixlore.dev>
In-Reply-To: <551954@nixpkgs.nixlore.dev>
References: <551954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551954/commits/11fe71cb9ba796caa269049144f07417941d540a
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 pkgs/by-name/te/textadept/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/textadept/package.nix b/pkgs/by-name/te/textadept/package.nix
index ecadd35baef9..dd6fded9dac7 100644
--- a/pkgs/by-name/te/textadept/package.nix
+++ b/pkgs/by-name/te/textadept/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ] ++ lib.optionals withQt [ qt6.wrapQtAppsHook  qt6.qt5compat ];
 
-  buildInputs = lib.optionals withQt [ qt6Packages.qtbase ] ++ lib.optionals withCurses ncurses;
+  buildInputs = lib.optionals withQt [ qt6.qtbase ] ++ lib.optionals withCurses ncurses;
 
   cmakeFlags =
     lib.optional withQt [ "-DQT=ON" ]
