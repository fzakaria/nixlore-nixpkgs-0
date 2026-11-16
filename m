From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubecfg: 0.38.0 -> 0.43.0
Date: Mon, 16 Nov 2026 21:45:39 +0000
Message-ID: <589189.patch.8ad55d3388fb@nixpkgs.nixlore.dev>
In-Reply-To: <589189@nixpkgs.nixlore.dev>
References: <589189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589189/commits/8ad55d3388fb008c2797b605e6865013514e4e2a
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the failing build: https://hydra.nixos.org/build/352610629

This version contains the upstream commit that reads the layer digest from the
manifest instead of hardcoding the gzip digest.

Assisted-by: DeepSeek 4.1 Flash on Neuralwatt
---
 pkgs/by-name/ku/kubecfg/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubecfg/package.nix b/pkgs/by-name/ku/kubecfg/package.nix
index 6eeb459c8fdf..c5da54e85b56 100644
--- a/pkgs/by-name/ku/kubecfg/package.nix
+++ b/pkgs/by-name/ku/kubecfg/package.nix
@@ -8,16 +8,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubecfg";
-  version = "0.38.0";
+  version = "0.43.0";
 
   src = fetchFromGitHub {
     owner = "kubecfg";
     repo = "kubecfg";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-zUPz/y47thlGDw1OFsHO6+WG6PuLzKGn17SnhO7okiw=";
+    hash = "sha256-or7xRjyo0mjgnJnDZPD2YklGo32rWYg7iaPtUzj2ijw=";
   };
 
-  vendorHash = "sha256-irXFpynf0o9+JCAU78NFtW70AYpqWsYBSvk8JhIRFC8=";
+  vendorHash = "sha256-FMC3d2RmFlXMWiohVk7j/6S0HmrM7/smPDjOmBDAjQE=";
+
+  # Separate Go module used only to host-test the wasm build.
+  excludedPackages = [ "./wasm/hosttest" ];
 
   ldflags = [
     "-s"
