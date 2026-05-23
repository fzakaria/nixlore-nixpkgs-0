From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] git-gamble: wrap the other binary
Date: Sat, 23 May 2026 19:57:27 +0000
Message-ID: <523453.patch.35e1e78480a9@nixpkgs.nixlore.dev>
In-Reply-To: <523453@nixpkgs.nixlore.dev>
References: <523453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523453/commits/35e1e78480a9dd7378e8f5c6632431aad6d534ba
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-gamble/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-gamble/package.nix b/pkgs/by-name/gi/git-gamble/package.nix
index 3ce94ac84e06..ca03570da246 100644
--- a/pkgs/by-name/gi/git-gamble/package.nix
+++ b/pkgs/by-name/gi/git-gamble/package.nix
@@ -31,13 +31,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    installShellFiles
     makeWrapper
+    installShellFiles
   ];
   postInstall = ''
     wrapProgram $out/bin/git-gamble \
       --prefix PATH : "${lib.makeBinPath [ gitMinimal ]}"
 
+    wrapProgram $out/bin/git-time-keeper \
+      --prefix PATH : "${lib.makeBinPath [ gitMinimal ]}"
+
     export PATH="$PATH:$out/bin/"
 
     sh ./script/generate_completion.sh target/release/shell_completions/
