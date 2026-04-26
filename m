From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dummyhttp: 1.1.2 -> 1.1.3
Date: Sun, 26 Apr 2026 07:59:34 +0000
Message-ID: <513622.patch.390f35469db1@nixpkgs.nixlore.dev>
In-Reply-To: <513622@nixpkgs.nixlore.dev>
References: <513622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513622/commits/390f35469db1a993f57c2c859cc6f6791487215e
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dummyhttp/package.nix | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/du/dummyhttp/package.nix b/pkgs/by-name/du/dummyhttp/package.nix
index d3eee27af110..639b1e0c0353 100644
--- a/pkgs/by-name/du/dummyhttp/package.nix
+++ b/pkgs/by-name/du/dummyhttp/package.nix
@@ -1,27 +1,43 @@
 {
   lib,
+  cacert,
   fetchFromGitHub,
+  fetchpatch,
   rustPlatform,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dummyhttp";
-  version = "1.1.2";
+  version = "1.1.3";
 
   src = fetchFromGitHub {
     owner = "svenstaro";
     repo = "dummyhttp";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-J8TOOLTNvm6udkPdYTrjrCX/3D35lXeFDc0H5kki+Uk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JfI6r1hSCZePzUFpmR1vBU4qHXAvfSL5snF/X2zfN4o=";
   };
 
-  cargoHash = "sha256-566hk79oXApJm5p+gEgikV08n19hH1Tk36DvgPuQKLI=";
+  patches = [
+    # https://github.com/svenstaro/dummyhttp/pull/557
+    (fetchpatch {
+      url = "https://github.com/svenstaro/dummyhttp/commit/3418c1b29f1fbb007c3b559901aa1927ba41de37.patch";
+      hash = "sha256-jiDXuySZ+JRqqbx5zr5ES/OvxajQOsxj3DZ6AYGxkms=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cacert
+  ];
+
+  cargoHash = "sha256-klUifN8I0c7SnsH1V+LdUKJYimTnGV3QMRjEnUAVkfI=";
+
+  __darwinAllowLocalNetworking = true;
 
   meta = {
     description = "Super simple HTTP server that replies a fixed body with a fixed response code";
     homepage = "https://github.com/svenstaro/dummyhttp";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ tbutter ];
     mainProgram = "dummyhttp";
   };
 })
