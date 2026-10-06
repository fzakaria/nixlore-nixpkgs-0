From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mdcat: adapt manpage generation
Date: Tue, 06 Oct 2026 12:02:24 +0000
Message-ID: <570855.patch.38f6833a59f8@nixpkgs.nixlore.dev>
In-Reply-To: <570855@nixpkgs.nixlore.dev>
References: <570855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570855/commits/38f6833a59f85c22d4a7b857b68a7cf5770d5377
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdcat/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/md/mdcat/package.nix b/pkgs/by-name/md/mdcat/package.nix
index 778e735d4c4d..2c7857a71bc3 100644
--- a/pkgs/by-name/md/mdcat/package.nix
+++ b/pkgs/by-name/md/mdcat/package.nix
@@ -45,7 +45,10 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postInstall = ''
-    installManPage $releaseDir/build/mdcat-*/out/mdcat.1
+    asciidoctor -b manpage -a reproducible -o mdcat.1 mdcat.1.adoc
+    installManPage mdcat.1
+    ln -s mdcat.1 $out/share/man/man1/mdless.1
+    ln -s mdcat.1 $out/share/man/man1/mdpick.1
     ln -sr $out/bin/{mdcat,mdless}
     ln -sr $out/bin/{mdcat,mdpick}
     wrapProgram $out/bin/mdpick --suffix PATH : ${lib.makeBinPath [ fzf ]}
