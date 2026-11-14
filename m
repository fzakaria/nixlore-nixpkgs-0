From: "potoo0" <wqaz1413@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mihomo-tui: remap build paths for reproducibility
Date: Sat, 14 Nov 2026 12:26:27 +0000
Message-ID: <588124.patch.62605196710e@nixpkgs.nixlore.dev>
In-Reply-To: <588124@nixpkgs.nixlore.dev>
References: <588124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588124/commits/62605196710e97b8d7a622d9a43aa21f98e6dc38
X-GitHub-Login: potoo0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-tui/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/mi/mihomo-tui/package.nix b/pkgs/by-name/mi/mihomo-tui/package.nix
index e248496d07a0..196730a3d2e3 100644
--- a/pkgs/by-name/mi/mihomo-tui/package.nix
+++ b/pkgs/by-name/mi/mihomo-tui/package.nix
@@ -39,6 +39,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     VERGEN_DEFAULT_ON_ERROR = "1";
   };
 
+  preBuild = ''
+    # Remap build directory paths for deterministic output.
+    # Must be set in preBuild (not env) because $NIX_BUILD_TOP is a runtime
+    # bash variable that cannot be expanded in Nix string literals, and
+    # __structuredAttrs re-applies env vars between phases.
+    export RUSTFLAGS="--remap-path-prefix=$NIX_BUILD_TOP=/build ''${RUSTFLAGS:-}"
+  '';
+
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
