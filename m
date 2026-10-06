From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mdcat: add mdpick symlink
Date: Tue, 06 Oct 2026 12:02:22 +0000
Message-ID: <570855.patch.0ba34ff83daf@nixpkgs.nixlore.dev>
In-Reply-To: <570855@nixpkgs.nixlore.dev>
References: <570855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570855/commits/0ba34ff83daf3e8d39a68bba9313e504ce1533e7
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mdcat/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/text/mdcat/default.nix b/pkgs/tools/text/mdcat/default.nix
index 988d07f7fa4d..35324599553c 100644
--- a/pkgs/tools/text/mdcat/default.nix
+++ b/pkgs/tools/text/mdcat/default.nix
@@ -10,6 +10,9 @@
   ansi2html,
   less,
   installShellFiles,
+  makeWrapper,
+  fzf,
+  less,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -27,6 +30,7 @@ rustPlatform.buildRustPackage rec {
     pkg-config
     asciidoctor
     installShellFiles
+    makeWrapper
   ];
   buildInputs = [
     curl
@@ -37,15 +41,20 @@ rustPlatform.buildRustPackage rec {
 
   nativeCheckInputs = [
     ansi2html
+    # mdpick test pipes through `less -r`
+    # Upstream fix: https://github.com/BIRSAx2/mdcat/pull/54
+    # Can be removed when upstream is merged and released
     less
   ];
 
   postInstall = ''
     installManPage $releaseDir/build/mdcat-*/out/mdcat.1
     ln -sr $out/bin/{mdcat,mdless}
+    ln -sr $out/bin/{mdcat,mdpick}
+    wrapProgram $out/bin/mdpick --suffix PATH : ${lib.makeBinPath [ fzf ]}
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    for bin in mdcat mdless; do
+    for bin in mdcat mdless mdpick; do
       installShellCompletion --cmd $bin \
         --bash <($out/bin/$bin --completions bash) \
         --fish <($out/bin/$bin --completions fish) \
