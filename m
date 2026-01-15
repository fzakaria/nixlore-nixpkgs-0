From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logdy: use finalAttrs
Date: Thu, 15 Jan 2026 22:59:26 +0000
Message-ID: <480508.patch.9da22d88843b@nixpkgs.nixlore.dev>
In-Reply-To: <480508@nixpkgs.nixlore.dev>
References: <480508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480508/commits/9da22d88843b6b2080bf6ec6474a2aeedc00b99f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logdy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/logdy/package.nix b/pkgs/by-name/lo/logdy/package.nix
index 842ec1e4d894..417f69877334 100644
--- a/pkgs/by-name/lo/logdy/package.nix
+++ b/pkgs/by-name/lo/logdy/package.nix
@@ -5,14 +5,14 @@
   installShellFiles,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "logdy";
   version = "0.17.1";
 
   src = fetchFromGitHub {
     owner = "logdyhq";
     repo = "logdy-core";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-NV1vgHUeIH1k1E5hdO3fXrXl1+B30AUM2aexlxz5g8o=";
   };
 
@@ -67,4 +67,4 @@ buildGoModule rec {
     ];
     mainProgram = "logdy";
   };
-}
+})
