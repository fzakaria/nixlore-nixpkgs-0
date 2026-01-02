From: "hellodword" <46193371+hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] batsignal: fix build
Date: Fri, 02 Jan 2026 12:42:08 +0000
Message-ID: <476228.patch.edbf509c0359@nixpkgs.nixlore.dev>
In-Reply-To: <476228@nixpkgs.nixlore.dev>
References: <476228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476228/commits/edbf509c0359cff5a80f7822902647305cdd45b7
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/batsignal/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ba/batsignal/package.nix b/pkgs/by-name/ba/batsignal/package.nix
index 3f41df8f6263..17b20e4acc99 100644
--- a/pkgs/by-name/ba/batsignal/package.nix
+++ b/pkgs/by-name/ba/batsignal/package.nix
@@ -25,6 +25,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   installFlags = [ "PREFIX=${placeholder "out"}" ];
 
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=incompatible-pointer-types"
+  ];
+
   meta = {
     homepage = "https://github.com/electrickite/batsignal";
     description = "Lightweight battery daemon written in C";
