From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] k3s: replace `makeWrapper` with `makeBinaryWrapper`
Date: Mon, 08 Sep 2025 19:40:37 +0000
Message-ID: <441287.patch.6739ee06bf4e@nixpkgs.nixlore.dev>
In-Reply-To: <441287@nixpkgs.nixlore.dev>
References: <441287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441287/commits/6739ee06bf4e64fab9cc76f7371d1c1fc19e0de4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/k3s/builder.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index ca7abb1723b5..058970e8b033 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -55,7 +55,7 @@ lib:
   kmod,
   lib,
   libseccomp,
-  makeWrapper,
+  makeBinaryWrapper,
   nixosTests,
   overrideBundleAttrs ? { }, # An attrSet/function to override the `k3sBundle` derivation.
   overrideCniPluginsAttrs ? { }, # An attrSet/function to override the `k3sCNIPlugins` derivation.
@@ -391,7 +391,7 @@ buildGoModule (finalAttrs: {
   buildInputs = finalAttrs.k3sRuntimeDeps;
 
   nativeBuildInputs = [
-    makeWrapper
+    makeBinaryWrapper
     rsync
     yq-go
     zstd
