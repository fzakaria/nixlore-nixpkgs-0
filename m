From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mjpg-streamer: unstable-2019-05-24 -> 1.0.0
Date: Sat, 26 Sep 2026 22:51:26 +0000
Message-ID: <567266.patch.7ce066eb08cd@nixpkgs.nixlore.dev>
In-Reply-To: <567266@nixpkgs.nixlore.dev>
References: <567266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567266/commits/7ce066eb08cdfa7f359a05802b7987b395d6f03b
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mj/mjpg-streamer/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mj/mjpg-streamer/package.nix b/pkgs/by-name/mj/mjpg-streamer/package.nix
index 4eee1013c963..4235e1b71628 100644
--- a/pkgs/by-name/mj/mjpg-streamer/package.nix
+++ b/pkgs/by-name/mj/mjpg-streamer/package.nix
@@ -6,15 +6,18 @@
   libjpeg,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mjpg-streamer";
-  version = "unstable-2019-05-24";
+  version = "1.0.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jacksonliam";
     repo = "mjpg-streamer";
-    rev = "501f6362c5afddcfb41055f97ae484252c85c912";
-    sha256 = "1cl159svfs1zzzrd3zgn4x7qy6751bvlnxfwf5hn5fmg4iszajw7";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Q+B/T2Mpavxy54Z27LtaiVIGeQep5L8+XaQEJMS7AXE=";
   };
 
   patches = [
@@ -46,4 +49,4 @@ stdenv.mkDerivation {
     maintainers = [ ];
     mainProgram = "mjpg_streamer";
   };
-}
+})
