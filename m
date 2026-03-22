From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asciijump: move NIX_CFLAGS_COMPILE into env for structuredAttrs
Date: Sun, 22 Mar 2026 22:03:24 +0000
Message-ID: <502318.patch.6bfef7d6c84c@nixpkgs.nixlore.dev>
In-Reply-To: <502318@nixpkgs.nixlore.dev>
References: <502318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502318/commits/6bfef7d6c84c6c5dcd61c7e176d1888d3d2bc255
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asciijump/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/asciijump/package.nix b/pkgs/by-name/as/asciijump/package.nix
index cb9659bbec29..06c2e34306b7 100644
--- a/pkgs/by-name/as/asciijump/package.nix
+++ b/pkgs/by-name/as/asciijump/package.nix
@@ -28,7 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   enableParallelBuilding = true;
 
-  NIX_CFLAGS_COMPILE = [ "-fsigned-char" ];
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-fsigned-char"
+  ];
 
   nativeBuildInputs = [ ctags ];
   buildInputs = [ slang ];
