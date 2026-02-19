From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/27] curlftpfs: move CFLAGS into env for structuredAttrs
Date: Thu, 19 Feb 2026 18:25:07 +0000
Message-ID: <492201.patch.29eac34e159b@nixpkgs.nixlore.dev>
In-Reply-To: <492201@nixpkgs.nixlore.dev>
References: <492201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492201/commits/29eac34e159bfc7df3e945c16302178141af7a82
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curlftpfs/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/curlftpfs/package.nix b/pkgs/by-name/cu/curlftpfs/package.nix
index 2d4b90b9c764..9404af4c3830 100644
--- a/pkgs/by-name/cu/curlftpfs/package.nix
+++ b/pkgs/by-name/cu/curlftpfs/package.nix
@@ -39,7 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
-  CFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-D__off_t=off_t";
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    CFLAGS = "-D__off_t=off_t";
+  };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # Fix the build on macOS with macFUSE installed. Needs autoreconfHook for
