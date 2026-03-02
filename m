From: "rucadi" <ruben.cano96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devcontainer: fix build and upgrade to nodejs 24
Date: Mon, 02 Mar 2026 19:24:56 +0000
Message-ID: <495923.patch.9db9098601e1@nixpkgs.nixlore.dev>
In-Reply-To: <495923@nixpkgs.nixlore.dev>
References: <495923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495923/commits/9db9098601e1ceb072aaa01c1bd3f2ef71306f5c
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devcontainer/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/de/devcontainer/package.nix b/pkgs/by-name/de/devcontainer/package.nix
index 63b4ca0d7ddd..ff4b6d705edd 100644
--- a/pkgs/by-name/de/devcontainer/package.nix
+++ b/pkgs/by-name/de/devcontainer/package.nix
@@ -4,7 +4,7 @@
   fetchYarnDeps,
   fetchFromGitHub,
   fixup-yarn-lock,
-  nodejs_20,
+  nodejs,
   node-gyp,
   python3,
   makeBinaryWrapper,
@@ -14,10 +14,6 @@
   docker-compose,
   nix-update-script,
 }:
-
-let
-  nodejs = nodejs_20; # does not build with 22
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "devcontainer";
   version = "0.83.0";
