From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/68] bigquery-emulator: refactor
Date: Fri, 06 Feb 2026 21:29:38 +0000
Message-ID: <487760.patch.d0c7fa788055@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/d0c7fa7880558681c78ce2314b7c66f5fcc256a8
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/bi/bigquery-emulator/package.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/bi/bigquery-emulator/package.nix b/pkgs/by-name/bi/bigquery-emulator/package.nix
index bda65e4a026d..933570797da3 100644
--- a/pkgs/by-name/bi/bigquery-emulator/package.nix
+++ b/pkgs/by-name/bi/bigquery-emulator/package.nix
@@ -4,21 +4,19 @@
   fetchFromGitHub,
   lib,
 }:
-let
-  version = "0.6.6";
-  pname = "bigquery-emulator";
-in
+
 buildGoModule.override
   {
     stdenv = pkgs.clangStdenv;
   }
-  {
-    inherit pname version;
+  (finalAttrs: {
+    version = "0.6.6";
+    pname = "bigquery-emulator";
 
     src = fetchFromGitHub {
       owner = "goccy";
       repo = "bigquery-emulator";
-      tag = "v${version}";
+      tag = "v${finalAttrs.version}";
       hash = "sha256-iAVbxbm1G7FIWTB5g6Ff8h2dZjZssONA2MOCGuvK180=";
     };
 
@@ -29,16 +27,16 @@ buildGoModule.override
       rm -r internal/cmd/generator
     '';
 
-    ldflags = [ "-s -w -X main.version=${version} -X main.revision=v${version}" ];
+    ldflags = [ "-s -w -X main.version=${finalAttrs.version} -X main.revision=v${finalAttrs.version}" ];
 
     doCheck = false;
 
     meta = {
       description = "BigQuery emulator server implemented in Go";
       homepage = "https://github.com/goccy/bigquery-emulator";
-      changelog = "https://github.com/goccy/pname/releases/tag/v${version}";
+      changelog = "https://github.com/goccy/pname/releases/tag/v${finalAttrs.version}";
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [ tarantoj ];
       mainProgram = "bigquery-emulator";
     };
-  }
+  })
