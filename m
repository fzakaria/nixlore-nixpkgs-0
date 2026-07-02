From: "Ephemeral" <ephemeral.those316@slmails.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar-lyric: 0.16.0 -> 0.17.0
Date: Thu, 02 Jul 2026 05:29:36 +0000
Message-ID: <537678.patch.251340313034@nixpkgs.nixlore.dev>
In-Reply-To: <537678@nixpkgs.nixlore.dev>
References: <537678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537678/commits/251340313034a9a48444454740042fbff1e14508
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waybar-lyric/package.nix | 34 +++++++++++++++++-------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/wa/waybar-lyric/package.nix b/pkgs/by-name/wa/waybar-lyric/package.nix
index 94f9bc36a9fe..b65406565cc9 100644
--- a/pkgs/by-name/wa/waybar-lyric/package.nix
+++ b/pkgs/by-name/wa/waybar-lyric/package.nix
@@ -1,24 +1,27 @@
 {
   stdenv,
   lib,
+  ffmpeg,
+  makeWrapper,
   buildGoModule,
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
   installShellFiles,
+  withEmbeddedLyric ? false,
 }:
 buildGoModule (finalAttrs: {
   pname = "waybar-lyric";
-  version = "0.16.0";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "Nadim147c";
     repo = "waybar-lyric";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1kUAOR7p27pLMH7zlbj+tTlIh0f8JQuWhzQVWvOyKoo=";
+    hash = "sha256-5tMRAq37CZQYemXfJwmj9cj1gR5i9Zii9fqTPDCw45A=";
   };
 
-  vendorHash = "sha256-pzHNa/55n84VSFaWmgOtwWmmDLoNE6o8mgpFCz7r8FQ=";
+  vendorHash = "sha256-zVyUxpAqsWY3/dXlBhPX/o41UP5Afn38JauQsWUqLMk=";
 
   ldflags = [
     "-s"
@@ -26,13 +29,24 @@ buildGoModule (finalAttrs: {
     "-X main.Version=${finalAttrs.version}"
   ];
 
-  nativeBuildInputs = [ installShellFiles ];
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd waybar-lyric \
-      --bash <($out/bin/waybar-lyric _carapace bash) \
-      --fish <($out/bin/waybar-lyric _carapace fish) \
-      --zsh <($out/bin/waybar-lyric _carapace zsh)
-  '';
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  propagatedBuildInputs = lib.optional withEmbeddedLyric ffmpeg;
+
+  postInstall =
+    lib.optionalString withEmbeddedLyric ''
+      wrapProgram $out/bin/waybar-lyric \
+        --prefix PATH : ${lib.makeBinPath finalAttrs.propagatedBuildInputs}
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd waybar-lyric \
+        --bash <($out/bin/waybar-lyric _carapace bash) \
+        --fish <($out/bin/waybar-lyric _carapace fish) \
+        --zsh <($out/bin/waybar-lyric _carapace zsh)
+    '';
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
