From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flamerobin: 0.9.14 -> 0.9.15
Date: Thu, 03 Dec 2026 20:21:10 +0000
Message-ID: <597195.patch.464eb1daf0cc@nixpkgs.nixlore.dev>
In-Reply-To: <597195@nixpkgs.nixlore.dev>
References: <597195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597195/commits/464eb1daf0cc0e2cc853d8869a4c068ca61cd4df
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
(cherry picked from commit 604da95edf37ede914264e0a087e362864fe3623)
---
 pkgs/by-name/fl/flamerobin/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flamerobin/package.nix b/pkgs/by-name/fl/flamerobin/package.nix
index c2027f8898a4..f1c29f340ecf 100644
--- a/pkgs/by-name/fl/flamerobin/package.nix
+++ b/pkgs/by-name/fl/flamerobin/package.nix
@@ -9,18 +9,22 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "0.9.14";
+  version = "0.9.15";
   pname = "flamerobin";
 
   src = fetchFromGitHub {
     owner = "mariuz";
     repo = "flamerobin";
     tag = finalAttrs.version;
-    hash = "sha256-IwJEFF3vP0BC9PoMoY+XPLT+ygXnFXP/TWaqjdQWs8s=";
+    hash = "sha256-s11bX8rYlkxf0vhcq36V/w9wJXaC/JymAtiAvEJ6pxA=";
   };
 
   enableParallelBuilding = true;
 
+  postPatch = ''
+    patchShebangs --build update-revision-info.sh
+  '';
+
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
