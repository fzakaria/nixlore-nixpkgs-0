From: "Mahmoud Abduljawad" <mahmoud@masaar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] feat(prisma-engines): upgrade to v7.0.1
Date: Tue, 02 Dec 2025 16:17:27 +0000
Message-ID: <467188.patch.d7abc0278686@nixpkgs.nixlore.dev>
In-Reply-To: <467188@nixpkgs.nixlore.dev>
References: <467188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467188/commits/d7abc027868613d1934859c596b7cf13213f0d86
X-GitHub-Login: mahmoudajawad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove `cargo` instructions to build obsolete packages `query-engine`,
`query-engine-node-api`

Remove obsolete env variables `PRISMA_QUERY_ENGINE_BINARY`, `PRISMA_QUERY_ENGINE_LIBRARY`
---
 pkgs/by-name/pr/prisma-engines/package.nix   | 15 +++------------
 pkgs/by-name/pr/prisma-engines/setup-hook.sh |  2 --
 2 files changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/pr/prisma-engines/package.nix b/pkgs/by-name/pr/prisma-engines/package.nix
index 94be72fc5897..b9126b9456a4 100644
--- a/pkgs/by-name/pr/prisma-engines/package.nix
+++ b/pkgs/by-name/pr/prisma-engines/package.nix
@@ -5,7 +5,6 @@
   pkg-config,
   protobuf,
   rustPlatform,
-  stdenv,
 }:
 
 # Updating this package will force an update for prisma. The
@@ -13,16 +12,16 @@
 # function correctly.
 rustPlatform.buildRustPackage rec {
   pname = "prisma-engines";
-  version = "6.18.0";
+  version = "7.0.1";
 
   src = fetchFromGitHub {
     owner = "prisma";
     repo = "prisma-engines";
     rev = version;
-    hash = "sha256-p198o8ON5mGPCxK+gE0mW+JVyQlNsCsqwa8D4MNBkpA=";
+    hash = "sha256-+8k+M2+WySR2CeywYlhU/jd3av/4UeUoEOlO/qHUk5o=";
   };
 
-  cargoHash = "sha256-bNl04GoxLX+B8dPgqWL/VarreBVebjwNDwQjtQcJnsg=";
+  cargoHash = "sha256-n83hJfSlvuaoBb3w9Rk8+q2emjGCoPDHhFdoVzhf4sM=";
 
   # Use system openssl.
   OPENSSL_NO_VENDOR = 1;
@@ -45,20 +44,12 @@ rustPlatform.buildRustPackage rec {
   '';
 
   cargoBuildFlags = [
-    "-p"
-    "query-engine"
-    "-p"
-    "query-engine-node-api"
     "-p"
     "schema-engine-cli"
     "-p"
     "prisma-fmt"
   ];
 
-  postInstall = ''
-    mv $out/lib/libquery_engine${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libquery_engine.node
-  '';
-
   # Tests are long to compile
   doCheck = false;
 
diff --git a/pkgs/by-name/pr/prisma-engines/setup-hook.sh b/pkgs/by-name/pr/prisma-engines/setup-hook.sh
index 9579b47666bf..719845167aed 100644
--- a/pkgs/by-name/pr/prisma-engines/setup-hook.sh
+++ b/pkgs/by-name/pr/prisma-engines/setup-hook.sh
@@ -1,4 +1,2 @@
 export PRISMA_SCHEMA_ENGINE_BINARY="@out@/bin/schema-engine"
-export PRISMA_QUERY_ENGINE_BINARY="@out@/bin/query-engine"
-export PRISMA_QUERY_ENGINE_LIBRARY="@out@/lib/libquery_engine.node"
 export PRISMA_FMT_BINARY="@out@/bin/prisma-fmt"
