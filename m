From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.rocprof-compute-viewer: modernize
Date: Fri, 09 Oct 2026 06:00:43 +0000
Message-ID: <572019.patch.03dcf13aab72@nixpkgs.nixlore.dev>
In-Reply-To: <572019@nixpkgs.nixlore.dev>
References: <572019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572019/commits/03dcf13aab724bc9473ade26ee905b070ae50d22
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../rocm-modules/rocprof-compute-viewer/default.nix          | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/rocm-modules/rocprof-compute-viewer/default.nix b/pkgs/development/rocm-modules/rocprof-compute-viewer/default.nix
index c701d65d4b67..120f6e037bab 100644
--- a/pkgs/development/rocm-modules/rocprof-compute-viewer/default.nix
+++ b/pkgs/development/rocm-modules/rocprof-compute-viewer/default.nix
@@ -19,6 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-hjwqU5TxV4p2EjGy5haQfQqItVtYMI7i/VIfrKZvqhE=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -46,7 +49,9 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Visualization tool for AMD GPU thread traces from rocprofv3 --att";
     homepage = "https://github.com/ROCm/rocprof-compute-viewer";
+    changelog = "https://github.com/ROCm/rocprof-compute-viewer/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
+    teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
     mainProgram = "rocprof-compute-viewer";
   };
