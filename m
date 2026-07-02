From: "Henrique Oliveira" <github@m0streng0.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ostui: 1.3.3 -> 1.3.4
Date: Thu, 02 Jul 2026 10:35:12 +0000
Message-ID: <537763.patch.290cf7a3367f@nixpkgs.nixlore.dev>
In-Reply-To: <537763@nixpkgs.nixlore.dev>
References: <537763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537763/commits/290cf7a3367fd20263a68d8b426a6275ffc033dd
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched to nocgo on Linux as supported by upstream. macOS still falls back to CGO to allow the internal linker to find Apple frameworks.
---
 pkgs/by-name/os/ostui/package.nix | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/os/ostui/package.nix b/pkgs/by-name/os/ostui/package.nix
index a1b51c13c2c5..4df20e07790f 100644
--- a/pkgs/by-name/os/ostui/package.nix
+++ b/pkgs/by-name/os/ostui/package.nix
@@ -8,24 +8,25 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "ostui";
-  version = "1.3.3";
+  version = "1.3.4";
 
   src = fetchFromSourcehut {
     owner = "~ser";
     repo = "ostui";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Zm7j4s+GLILLnH+CjF8JsJB4APYeWV7TyCUkKLW2SGQ=";
+    hash = "sha256-+8YZiFV86SuTYQT+FTMo55dQy/W35hD+mcJp8MUz17s=";
   };
 
-  vendorHash = "sha256-yhoTwouYlv2VkCWmvwvvpbQmrFwzwpraf0EV2Tegq94=";
+  vendorHash = "sha256-cCyOG6nqlw2DPbA1dCuki5cpDy9LmZV/3YGyB3nCreI=";
 
-  nativeBuildInputs = [
-    pkg-config
-  ];
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ pkg-config ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ mpv-unwrapped ];
 
-  buildInputs = [
-    mpv-unwrapped
-  ];
+  postConfigure = lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace vendor/github.com/gen2brain/go-mpv/purego_linux.go \
+      --replace-warn '"libmpv.so"' '"${lib.getLib mpv-unwrapped}/lib/libmpv.so"' \
+      --replace-warn '"libmpv.so.2"' '"${lib.getLib mpv-unwrapped}/lib/libmpv.so.2"'
+  '';
 
   ldflags = [
     "-s"
@@ -33,9 +34,7 @@ buildGoModule (finalAttrs: {
     "-X main.Version=${finalAttrs.version}"
   ];
 
-  env = {
-    CGO_ENABLED = "1";
-  };
+  env.CGO_ENABLED = if stdenv.hostPlatform.isLinux then "0" else "1";
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 
