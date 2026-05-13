From: "Bet4" <0xbet4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marktext: fix build
Date: Wed, 13 May 2026 02:25:15 +0000
Message-ID: <519620.patch.8dd181f77c57@nixpkgs.nixlore.dev>
In-Reply-To: <519620@nixpkgs.nixlore.dev>
References: <519620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519620/commits/8dd181f77c57596ef0d086d6410f4c3c2dfe2af5
X-GitHub-Login: bet4it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marktext/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
index e27e971ca820..6f3503763737 100644
--- a/pkgs/by-name/ma/marktext/package.nix
+++ b/pkgs/by-name/ma/marktext/package.nix
@@ -8,6 +8,7 @@
   nodejs,
   electron,
   python3,
+  node-gyp,
   libx11,
   xorgproto,
   libxkbfile,
@@ -51,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     (python3.withPackages (ps: with ps; [ packaging ]))
     pkg-config
     nodejs
+    node-gyp
     node-gyp-build
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
