From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: build manpage in man output
Date: Tue, 24 Nov 2026 08:48:29 +0000
Message-ID: <592487.patch.c71552a7385c@nixpkgs.nixlore.dev>
In-Reply-To: <592487@nixpkgs.nixlore.dev>
References: <592487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592487/commits/c71552a7385caabf8041695b5f0c48b2b4566af9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

docker --help is insufficiant

manpage used to be built but it was removed in 2ba84d7fb52e5

(cherry picked from commit aed050c6cdcd6f6c34283fb57ace765a3d81ceb4)
---
 .../virtualization/docker/default.nix          | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 769dd638fd04..e760ad9f6330 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -266,6 +266,9 @@ let
       dockerCliPluginsDirs = lib.strings.concatStringsSep ":" (
         map (p: "${p}/libexec/docker/cli-plugins") plugins
       );
+
+      # Older versions' manpage script needs network access to vendor go-md2man
+      withManPages = lib.versionAtLeast version "29";
     in
     buildGoModule (
       {
@@ -309,7 +312,7 @@ let
           ];
 
         postPatch = ''
-          patchShebangs man scripts/build/
+          patchShebangs man scripts/
           substituteInPlace ./scripts/build/.variables --replace-fail "set -eu" ""
         '';
 
@@ -327,16 +330,25 @@ let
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
