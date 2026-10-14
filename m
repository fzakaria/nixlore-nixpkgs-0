From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] libnvidia-container: move debug symbols to a separate output
Date: Wed, 14 Oct 2026 12:35:01 +0000
Message-ID: <573995.patch.62a2647fc4e5@nixpkgs.nixlore.dev>
In-Reply-To: <573995@nixpkgs.nixlore.dev>
References: <573995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573995/commits/62a2647fc4e5acb61c5a5a3c8a2d53bf80598294
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drops gcc and five -dev outputs from the runtime closure (430MB -> 82MB).

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/li/libnvidia-container/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libnvidia-container/package.nix b/pkgs/by-name/li/libnvidia-container/package.nix
index 734eeecac985..570518cf0089 100644
--- a/pkgs/by-name/li/libnvidia-container/package.nix
+++ b/pkgs/by-name/li/libnvidia-container/package.nix
@@ -41,6 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-FlHMGMyKkqqtIAl/T5nGkfZNsurcoltKwxn2lSIOq7g=";
   };
 
+  outputs = [
+    "out"
+    "debug"
+  ];
+
   patches = [
     # Locations of nvidia driver libraries are not resolved via ldconfig which
     # doesn't get used on NixOS.
@@ -160,6 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
     in
     ''
       remove-references-to -t "${go}" $out/lib/libnvidia-container-go.so.${finalAttrs.version}
+      moveToOutput lib/debug "$debug"
       wrapProgram $out/bin/nvidia-container-cli --prefix LD_LIBRARY_PATH : ${libraryPath}
     '';
   disallowedReferences = [ go ];
