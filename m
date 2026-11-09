From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wizer: fix build with system zstd
Date: Mon, 09 Nov 2026 22:49:00 +0000
Message-ID: <585752.patch.c22cd25c7e4b@nixpkgs.nixlore.dev>
In-Reply-To: <585752@nixpkgs.nixlore.dev>
References: <585752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585752/commits/c22cd25c7e4b2ca81e0e79c917d5b9f6b726d3b0
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wizer/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/wi/wizer/package.nix b/pkgs/by-name/wi/wizer/package.nix
index f7b9f1811daf..f460d24e2689 100644
--- a/pkgs/by-name/wi/wizer/package.nix
+++ b/pkgs/by-name/wi/wizer/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  zstd,
   testers,
   wizer,
   writableTmpDirAsHomeHook,
@@ -31,6 +33,10 @@ rustPlatform.buildRustPackage rec {
     "cli"
   ];
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ zstd ];
+
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   meta = {
