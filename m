From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bruno-cli: remove canvas buildtime dependencies
Date: Sun, 11 Oct 2026 12:18:33 +0000
Message-ID: <572790.patch.bd56ea3e2feb@nixpkgs.nixlore.dev>
In-Reply-To: <572790@nixpkgs.nixlore.dev>
References: <572790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572790/commits/bd56ea3e2febef46544ba044597f3520474c4a1f
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bruno-cli/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
index 3feb18f23ddf..1b9f25f19bf0 100644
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
