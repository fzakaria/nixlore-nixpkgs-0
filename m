From: "Lee Bousfield" <ljbousfield@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] hyprpicker: Don't strip debug builds and add separateDebugInfo otherwise
Date: Thu, 02 Jul 2026 16:18:13 +0000
Message-ID: <537866.patch.235b0a649a33@nixpkgs.nixlore.dev>
In-Reply-To: <537866@nixpkgs.nixlore.dev>
References: <537866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537866/commits/235b0a649a3392bd5615e8c68e76ccc0160d6919
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprpicker/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyprpicker/package.nix b/pkgs/by-name/hy/hyprpicker/package.nix
index 006aa5d9472b..c427bd3cfb20 100644
--- a/pkgs/by-name/hy/hyprpicker/package.nix
+++ b/pkgs/by-name/hy/hyprpicker/package.nix
@@ -29,7 +29,10 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ABumeksE8Bvtdb6g4vJ2jA9BLlYHnXU86VAuKJhBPoY=";
   };
 
-  cmakeBuildType = if debug then "Debug" else "Release";
+  cmakeBuildType = if debug then "Debug" else "RelWithDebInfo";
+
+  dontStrip = debug;
+  separateDebugInfo = !debug;
 
   nativeBuildInputs = [
     cmake
