From: "Konstantin Bogdanov" <konstantin@clickhouse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse, clickhouse-lts: fix darwin builds
Date: Mon, 24 Nov 2025 20:39:42 +0000
Message-ID: <464694.patch.6d72c9613b7a@nixpkgs.nixlore.dev>
In-Reply-To: <464694@nixpkgs.nixlore.dev>
References: <464694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464694/commits/6d72c9613b7ab9a52d3247e7338ef36c8ab387fc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a196836aa5b9458c5c4b1fa5f6c6b13363ababa)
---
 pkgs/by-name/cl/clickhouse/generic.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
index 72129d8a2b9b..6d15727f68d0 100644
--- a/pkgs/by-name/cl/clickhouse/generic.nix
+++ b/pkgs/by-name/cl/clickhouse/generic.nix
@@ -125,7 +125,7 @@ llvmStdenv.mkDerivation (finalAttrs: {
     lib.optional (lib.versions.majorMinor version == "25.8") (fetchpatch {
       # Disable building WASM lexer
       url = "https://github.com/ClickHouse/ClickHouse/commit/67a42b78cdf1c793e78c1adbcc34162f67044032.patch";
-      sha256 = "7VF+JSztqTWD+aunCS3UVNxlRdwHc2W5fNqzDyeo3Fc=";
+      hash = "sha256-7VF+JSztqTWD+aunCS3UVNxlRdwHc2W5fNqzDyeo3Fc=";
     })
     ++
 
@@ -133,8 +133,13 @@ llvmStdenv.mkDerivation (finalAttrs: {
         (fetchpatch {
           # Do not intercept memalign on darwin
           url = "https://github.com/ClickHouse/ClickHouse/commit/0cfd2dbe981727fb650f3b9935f5e7e7e843180f.patch";
-          sha256 = "1iNYZbugX2g2dxNR1ZiUthzPnhLUR8g118aG23yhgUo=";
-        });
+          hash = "sha256-1iNYZbugX2g2dxNR1ZiUthzPnhLUR8g118aG23yhgUo=";
+        })
+    ++ lib.optional (!lib.versionAtLeast version "25.11" && stdenv.hostPlatform.isDarwin) (fetchpatch {
+      # Remove flaky macOS SDK version detection
+      url = "https://github.com/ClickHouse/ClickHouse/commit/11e172a37bd0507d595d27007170090127273b33.patch";
+      hash = "sha256-oI7MrjMgJpIPTsci2IqEOs05dUGEMnjI/WqGp2N+rps=";
+    });
 
   postPatch = ''
     patchShebangs src/ utils/
