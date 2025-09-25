From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] git-recent: add missing phase hooks, use `install` command
Date: Thu, 25 Sep 2025 19:41:22 +0000
Message-ID: <446131.patch.e553bec2b8cb@nixpkgs.nixlore.dev>
In-Reply-To: <446131@nixpkgs.nixlore.dev>
References: <446131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446131/commits/e553bec2b8cb49422e2ddc9238878f93901b5358
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-recent/default.nix             | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/git-recent/default.nix b/pkgs/applications/version-management/git-recent/default.nix
index 7266798f9bcb..e1c895ce03cb 100644
--- a/pkgs/applications/version-management/git-recent/default.nix
+++ b/pkgs/applications/version-management/git-recent/default.nix
@@ -24,8 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
   dontBuild = true;
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp git-recent $out/bin
+    runHook preInstall
+
+    install -D -m755 -t $out/bin git-recent
+
     wrapProgram $out/bin/git-recent \
       --prefix PATH : "${
         lib.makeBinPath [
@@ -34,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
           util-linuxMinimal
         ]
       }"
+
+    runHook postInstall
   '';
 
   meta = {
