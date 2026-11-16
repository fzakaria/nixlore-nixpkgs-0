From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcsh: install bash and zsh completions
Date: Mon, 16 Nov 2026 19:25:11 +0000
Message-ID: <589132.patch.784b4122b202@nixpkgs.nixlore.dev>
In-Reply-To: <589132@nixpkgs.nixlore.dev>
References: <589132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589132/commits/784b4122b202be3be95b698eee285b88076e6d36
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release archive lacks the build-aux/*.am fragments that configure
needs to regenerate aminclude.am with the completion install rules, so
the completions were silently dropped. Install them manually.
---
 pkgs/by-name/vc/vcsh/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/vc/vcsh/package.nix b/pkgs/by-name/vc/vcsh/package.nix
index 1dd27462ac0e..89a180346d99 100644
--- a/pkgs/by-name/vc/vcsh/package.nix
+++ b/pkgs/by-name/vc/vcsh/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   autoreconfHook,
+  installShellFiles,
   makeWrapper,
   pkg-config,
   unzip,
@@ -28,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     # specifically. Regenerating files with autoreconf allows using newer
     # versions.
     autoreconfHook
+    installShellFiles
     makeWrapper
     pkg-config
     unzip
@@ -43,6 +45,15 @@ stdenv.mkDerivation (finalAttrs: {
       TestMost
     ]);
 
+  # The release archive lacks the build-aux/*.am fragments that configure
+  # needs to regenerate aminclude.am with the completion install rules,
+  # so install the completions manually.
+  postInstall = ''
+    installShellCompletion --cmd vcsh \
+      --bash completions/vcsh.bash \
+      --zsh completions/vcsh.zsh
+  '';
+
   outputs = [
     "out"
     "doc"
