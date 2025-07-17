From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] redmine: make use of finalAttrs
Date: Thu, 17 Jul 2025 22:09:56 +0000
Message-ID: <426224.patch.84b7b04db248@nixpkgs.nixlore.dev>
In-Reply-To: <426224@nixpkgs.nixlore.dev>
References: <426224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426224/commits/84b7b04db248b4d11fe43629569a93952d0b48b3
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit d0a438a3bdc2a2ab7129bb331516f6b8366ffbbc)
---
 pkgs/by-name/re/redmine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/redmine/package.nix b/pkgs/by-name/re/redmine/package.nix
index e724ce286c9b..28de7e0ff8b9 100644
--- a/pkgs/by-name/re/redmine/package.nix
+++ b/pkgs/by-name/re/redmine/package.nix
@@ -25,12 +25,12 @@ let
     ];
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "redmine";
   inherit version;
 
   src = fetchurl {
-    url = "https://www.redmine.org/releases/redmine-${version}.tar.gz";
+    url = "https://www.redmine.org/releases/redmine-${finalAttrs.version}.tar.gz";
     hash = "sha256-lNzFMRXgWBrEbmDD7ZMY8ZJs5GS6u7OF5SNiF9Hmpk4=";
   };
 
@@ -75,4 +75,4 @@ stdenv.mkDerivation rec {
     ];
     license = licenses.gpl2;
   };
-}
+})
