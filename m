From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfractint: compile with c17
Date: Thu, 26 Nov 2026 18:08:05 +0000
Message-ID: <593748.patch.cbe95b2c3518@nixpkgs.nixlore.dev>
In-Reply-To: <593748@nixpkgs.nixlore.dev>
References: <593748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593748/commits/cbe95b2c351842db3d76eb9d96b0faa6424813d7
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfractint/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xf/xfractint/package.nix b/pkgs/by-name/xf/xfractint/package.nix
index 0fc031909258..05e4f2fc040a 100644
--- a/pkgs/by-name/xf/xfractint/package.nix
+++ b/pkgs/by-name/xf/xfractint/package.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
     libxft
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   configurePhase = ''
     runHook preConfigure
 
