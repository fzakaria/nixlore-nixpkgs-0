From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bruno-cli: remove canvas buildtime dependencies
Date: Mon, 19 Oct 2026 07:23:54 +0000
Message-ID: <575866.patch.dcdb5acd9b94@nixpkgs.nixlore.dev>
In-Reply-To: <575866@nixpkgs.nixlore.dev>
References: <575866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575866/commits/dcdb5acd9b9462a1e48012a14fda68884d17ccc4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bd56ea3e2febef46544ba044597f3520474c4a1f)
---
 pkgs/by-name/br/bruno-cli/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
index 8f9c54f3e414..d0cd4c52f297 100644
--- a/pkgs/by-name/br/bruno-cli/package.nix
+++ b/pkgs/by-name/br/bruno-cli/package.nix
@@ -88,6 +88,12 @@ buildNpmPackage {
     rm -rf node_modules/{@tabler,pdfjs-dist,*redux*,prettier,@types*,*react*,*graphiql*,@swagger-api}
     rm -r node_modules/.bin
 
+    # canvas buildtime dependencies: https://github.com/NixOS/nixpkgs/issues/514862
+    rm -f node_modules/canvas/build/Makefile
+    rm -f node_modules/canvas/build/canvas.target.mk
+    rm -f node_modules/canvas/build/config.gypi
+    rm -R -f node_modules/canvas/build/Release/.deps/
+
     # unused file types
     for pattern in '*.map' '*.map.js' '*.ts'; do
       find . -type f -name "$pattern" -exec rm {} +
