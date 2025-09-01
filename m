From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tytools: use finalAttrs
Date: Mon, 01 Sep 2025 05:25:10 +0000
Message-ID: <439071.patch.0b9d155f2b79@nixpkgs.nixlore.dev>
In-Reply-To: <439071@nixpkgs.nixlore.dev>
References: <439071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439071/commits/0b9d155f2b79b6486166189707f8f06b51c792ce
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/tytools/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/embedded/tytools/default.nix b/pkgs/development/embedded/tytools/default.nix
index 8f459c038c2a..cbc30ece670c 100644
--- a/pkgs/development/embedded/tytools/default.nix
+++ b/pkgs/development/embedded/tytools/default.nix
@@ -6,14 +6,14 @@
   qt6,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tytools";
   version = "0.9.9";
 
   src = fetchFromGitHub {
     owner = "Koromix";
     repo = "rygel";
-    tag = "tytools/${version}";
+    tag = "tytools/${finalAttrs.version}";
     hash = "sha256-nQZaNYOTkx79UC0RHencKIQFSYUnQ9resdmmWTmgQxA=";
   };
 
@@ -53,4 +53,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = with maintainers; [ ahuzik ];
   };
-}
+})
