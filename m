From: "Nakama" <romain.baguet@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rqbit: add aws-lc to buildInputs
Date: Sun, 15 Nov 2026 09:45:37 +0000
Message-ID: <588523.patch.c8995d53aa41@nixpkgs.nixlore.dev>
In-Reply-To: <588523@nixpkgs.nixlore.dev>
References: <588523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588523/commits/c8995d53aa41aff0debb5da25c925c183a84212e
X-GitHub-Login: n4kama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rq/rqbit/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rq/rqbit/package.nix b/pkgs/by-name/rq/rqbit/package.nix
index 0f4ce2c66b8f..d4b00ffc9f31 100644
--- a/pkgs/by-name/rq/rqbit/package.nix
+++ b/pkgs/by-name/rq/rqbit/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
+  aws-lc,
   installShellFiles,
   pkg-config,
   openssl,
@@ -50,10 +51,10 @@ rustPlatform.buildRustPackage {
 
   nativeBuildInputs = [
     installShellFiles
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
+    pkg-config
+  ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ openssl ];
+  buildInputs = [ aws-lc ] ++ lib.optionals stdenv.hostPlatform.isLinux [ openssl ];
 
   preConfigure = ''
     mkdir -p crates/librqbit/webui/dist
