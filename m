From: "Benjamin Levy" <7348004+io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: require big-parallel to fix build
Date: Sun, 12 Jul 2026 16:07:20 +0000
Message-ID: <541088.patch.f2b7cbfe2ca5@nixpkgs.nixlore.dev>
In-Reply-To: <541088@nixpkgs.nixlore.dev>
References: <541088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541088/commits/f2b7cbfe2ca5338f90bff97ede8e5fd947e0d09a
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/base.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ki/kicad/base.nix b/pkgs/by-name/ki/kicad/base.nix
index 55976ff0e8c9..057874048b92 100644
--- a/pkgs/by-name/ki/kicad/base.nix
+++ b/pkgs/by-name/ki/kicad/base.nix
@@ -207,6 +207,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontStrip = debug;
 
+  # fixes: no space left on device
+  requiredSystemFeatures = [ "big-parallel" ];
+
   meta = {
     description = "Just the built source without the libraries";
     longDescription = ''
