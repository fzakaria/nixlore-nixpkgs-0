From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tokei: Do not use dontCargoUseSystemLibs
Date: Mon, 09 Nov 2026 02:17:32 +0000
Message-ID: <585225.patch.6ee6fdbefdf7@nixpkgs.nixlore.dev>
In-Reply-To: <585225@nixpkgs.nixlore.dev>
References: <585225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585225/commits/6ee6fdbefdf7368b4ff5080ba1f0b64ae7663ac0
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it changes in the future.
---
 pkgs/by-name/to/tokei/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tokei/package.nix b/pkgs/by-name/to/tokei/package.nix
index 846d4aaa4ab3..f5245e5e4438 100644
--- a/pkgs/by-name/to/tokei/package.nix
+++ b/pkgs/by-name/to/tokei/package.nix
@@ -24,10 +24,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
+  # Does not effect the final build output.
+  preCheck = ''
+    LIBGIT2_NO_VENDOR=0
+  '';
   checkInputs = lib.optionals stdenv.hostPlatform.isDarwin [ zlib ];
 
-  dontCargoUseSystemLibs = true;
-
   # enable all output formats
   buildFeatures = [ "all" ];
 
