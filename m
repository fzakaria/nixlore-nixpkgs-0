From: "Linus Vettiger" <linus4123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drat: Fix build on darwin
Date: Sat, 16 May 2026 16:42:31 +0000
Message-ID: <521012.patch.e3e65b576970@nixpkgs.nixlore.dev>
In-Reply-To: <521012@nixpkgs.nixlore.dev>
References: <521012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521012/commits/e3e65b576970f9511d23dc848a49434a97b74ceb
X-GitHub-Login: Linschlager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drat/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/dr/drat/package.nix b/pkgs/by-name/dr/drat/package.nix
index 41911e8ef407..6f21888aa8b9 100644
--- a/pkgs/by-name/dr/drat/package.nix
+++ b/pkgs/by-name/dr/drat/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  argp-standalone,
   fetchFromGitHub,
 }:
 
@@ -15,6 +16,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1NmqG73sP25Uqf7DiSPgt7drONOg9ZkrtCS0tYVjSU0=";
   };
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    argp-standalone
+  ];
+
   # Don't blow up on warnings; it makes upgrading the compiler difficult.
   postPatch = ''
     substituteInPlace Makefile --replace-fail "-Werror" ""
