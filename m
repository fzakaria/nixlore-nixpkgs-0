From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsv: fix build with gcc15
Date: Tue, 07 Apr 2026 01:07:11 +0000
Message-ID: <507444.patch.615c8be5346c@nixpkgs.nixlore.dev>
In-Reply-To: <507444@nixpkgs.nixlore.dev>
References: <507444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507444/commits/615c8be5346c66b3945429103e6cfd80b71ce245
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fs/fsv/package.nix b/pkgs/by-name/fs/fsv/package.nix
index 007d63be275d..5d3867bf044c 100644
--- a/pkgs/by-name/fs/fsv/package.nix
+++ b/pkgs/by-name/fs/fsv/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation rec {
     libGLU
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   installPhase = ''
     runHook preInstall
 
