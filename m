From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rqbit: use system aws-lc
Date: Mon, 09 Nov 2026 00:36:09 +0000
Message-ID: <585197.patch.4b1494c336b1@nixpkgs.nixlore.dev>
In-Reply-To: <585197@nixpkgs.nixlore.dev>
References: <585197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585197/commits/4b1494c336b16a3daeb638fa2b4da1ec72ce7ee2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rq/rqbit/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rq/rqbit/package.nix b/pkgs/by-name/rq/rqbit/package.nix
index 368ae13937c6..b2084e0c8ef4 100644
--- a/pkgs/by-name/rq/rqbit/package.nix
+++ b/pkgs/by-name/rq/rqbit/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   installShellFiles,
   pkg-config,
+  aws-lc,
   openssl,
   buildNpmPackage,
   nodejs,
@@ -51,10 +52,10 @@ rustPlatform.buildRustPackage {
 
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
