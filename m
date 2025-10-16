From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] wayland-bongocat: use stdenv CC instead of forcing `CC = gcc`
Date: Thu, 16 Oct 2025 20:43:30 +0000
Message-ID: <452723.patch.ae8a7fd9a240@nixpkgs.nixlore.dev>
In-Reply-To: <452723@nixpkgs.nixlore.dev>
References: <452723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452723/commits/ae8a7fd9a24092d722a161a83b039b6c25ec67c5
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

notably, this fixes cross compilation (in which `CC` is flavored,
like `aarch64-linux-gnu-gcc`).
---
 pkgs/by-name/wa/wayland-bongocat/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wa/wayland-bongocat/package.nix b/pkgs/by-name/wa/wayland-bongocat/package.nix
index a6135aab6dd2..da5455bd2fed 100644
--- a/pkgs/by-name/wa/wayland-bongocat/package.nix
+++ b/pkgs/by-name/wa/wayland-bongocat/package.nix
@@ -34,6 +34,11 @@ stdenv.mkDerivation (finalAttrs: {
     "release"
   ];
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'CC = gcc' 'CC ?= gcc'
+  '';
+
   installPhase = ''
     runHook preInstall
 
