From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] buildah: use `finalAttrs` pattern
Date: Wed, 03 Sep 2025 09:03:34 +0000
Message-ID: <439789.patch.714f9ce6264d@nixpkgs.nixlore.dev>
In-Reply-To: <439789@nixpkgs.nixlore.dev>
References: <439789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439789/commits/714f9ce6264d27966571ae632e416af5b5910bc0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/buildah/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/buildah/default.nix b/pkgs/development/tools/buildah/default.nix
index 7d30542ccec9..65c43aefa0b5 100644
--- a/pkgs/development/tools/buildah/default.nix
+++ b/pkgs/development/tools/buildah/default.nix
@@ -16,14 +16,14 @@
   buildah,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "buildah";
   version = "1.41.4";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "buildah";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-8I8njiMayfpodX2rj8MqYIhah3lvMgOY+agwlPYPij0=";
   };
 
@@ -84,8 +84,8 @@ buildGoModule rec {
     description = "Tool which facilitates building OCI images";
     mainProgram = "buildah";
     homepage = "https://buildah.io/";
-    changelog = "https://github.com/containers/buildah/releases/tag/v${version}";
+    changelog = "https://github.com/containers/buildah/releases/tag/v${finalAttrs.version}";
     license = licenses.asl20;
     teams = [ teams.podman ];
   };
-}
+})
