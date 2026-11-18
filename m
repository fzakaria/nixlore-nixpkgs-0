From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: build manpage in man output
Date: Wed, 18 Nov 2026 15:32:35 +0000
Message-ID: <589959.patch.aed050c6cdcd@nixpkgs.nixlore.dev>
In-Reply-To: <589959@nixpkgs.nixlore.dev>
References: <589959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589959/commits/aed050c6cdcd6f6c34283fb57ace765a3d81ceb4
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

docker --help is insufficiant

manpage used to be built but it was removed in 2ba84d7fb52e5
---
 .../virtualization/docker/default.nix          | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 31672accab19..b7f22dcac4a4 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -268,6 +268,9 @@ let
       dockerCliPluginsDirs = lib.strings.concatStringsSep ":" (
         map (p: "${p}/libexec/docker/cli-plugins") plugins
       );
+
+      # Older versions' manpage script needs network access to vendor go-md2man
+      withManPages = lib.versionAtLeast version "29";
     in
     buildGoModule (
       {
@@ -313,7 +316,7 @@ let
           ];
 
         postPatch = ''
-          patchShebangs man scripts/build/
+          patchShebangs man scripts/
           substituteInPlace ./scripts/build/.variables --replace-fail "set -eu" ""
         '';
 
@@ -331,16 +334,25 @@ let
           export VERSION="${version}"
           export BUILDTIME="1970-01-01T00:00:00Z"
           make dynbinary
-
+        ''
+        + lib.optionalString withManPages ''
+          make manpages
+        ''
+        + ''
           runHook postBuild
         '';
 
-        outputs = [ "out" ];
+        outputs = [ "out" ] ++ lib.optional withManPages "man";
 
         installPhase = ''
           runHook preInstall
 
           install -Dm755 ./build/docker $out/libexec/docker/docker
+        ''
+        + lib.optionalString withManPages ''
+          installManPage man/man*/*.[1-9]
+        ''
+        + ''
 
           makeWrapper $out/libexec/docker/docker $out/bin/docker \
             --prefix PATH : "$out/libexec/docker" \
