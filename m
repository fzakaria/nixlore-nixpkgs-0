From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] supermodel: fix build with GCC 15
Date: Tue, 05 May 2026 05:18:04 +0000
Message-ID: <516741.patch.c4c1507ce34e@nixpkgs.nixlore.dev>
In-Reply-To: <516741@nixpkgs.nixlore.dev>
References: <516741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516741/commits/c4c1507ce34e9aa6fd54e747471a25a0307ef17f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supermodel/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/su/supermodel/package.nix b/pkgs/by-name/su/supermodel/package.nix
index d3a748c31d78..2bff39fccd7a 100644
--- a/pkgs/by-name/su/supermodel/package.nix
+++ b/pkgs/by-name/su/supermodel/package.nix
@@ -20,6 +20,11 @@ stdenv.mkDerivation {
     hash = "sha256-3FdLBGxmi4Xj7ao2nvjLleJSTXvKQrhUWvnQr8DK/RY=";
   };
 
+  # Game.h is missing #include <cstdint>, which GCC 15 no longer provides transitively.
+  postPatch = ''
+    sed -i '/^#include <memory>/a #include <cstdint>' Src/Game.h
+  '';
+
   buildInputs = [
     libGLU
     SDL2
