From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] SDL2_ttf: split `dev` output
Date: Sun, 28 Jun 2026 22:42:17 +0000
Message-ID: <536473.patch.7eb5bba1b996@nixpkgs.nixlore.dev>
In-Reply-To: <536473@nixpkgs.nixlore.dev>
References: <536473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536473/commits/7eb5bba1b99672aad856202acd21508ae3649847
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

output size changes:
out: 200K -> 100K
dev: 0 -> 104K
---
 pkgs/by-name/sd/SDL2_ttf/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sd/SDL2_ttf/package.nix b/pkgs/by-name/sd/SDL2_ttf/package.nix
index fe27887ddfbb..ac53f4a4860c 100644
--- a/pkgs/by-name/sd/SDL2_ttf/package.nix
+++ b/pkgs/by-name/sd/SDL2_ttf/package.nix
@@ -21,6 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Cyvx57ZWitvbybuSRkP3nZ3tr+Bh+h7Wh9HZrE5FO/0=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   nativeBuildInputs = [
     SDL2
     pkg-config
