From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] containerd: enable structuredAttrs
Date: Sat, 24 Oct 2026 18:09:15 +0000
Message-ID: <578418.patch.4075162627ac@nixpkgs.nixlore.dev>
In-Reply-To: <578418@nixpkgs.nixlore.dev>
References: <578418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578418/commits/4075162627ac4fd873594ac6912f4b53905ac507
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/containerd/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/containerd/package.nix b/pkgs/by-name/co/containerd/package.nix
index 037faec43df4..199288724565 100644
--- a/pkgs/by-name/co/containerd/package.nix
+++ b/pkgs/by-name/co/containerd/package.nix
@@ -18,6 +18,8 @@ buildGoModule rec {
   pname = "containerd";
   version = "2.4.1";
 
+  __structuredAttrs = true;
+
   outputs = [
     "out"
     "doc"
@@ -68,13 +70,13 @@ buildGoModule rec {
 
   buildPhase = ''
     runHook preBuild
-    make $makeFlags
+    make "''${makeFlags[@]}"
     runHook postBuild
   '';
 
   installPhase = ''
     runHook preInstall
-    make $makeFlags $installTargets
+    make "''${makeFlags[@]}" "''${installTargets[@]}"
     runHook postInstall
   '';
 
