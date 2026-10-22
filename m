From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixtract: fix system libs
Date: Thu, 22 Oct 2026 07:19:13 +0000
Message-ID: <577213.patch.5b707fa5dad6@nixpkgs.nixlore.dev>
In-Reply-To: <577213@nixpkgs.nixlore.dev>
References: <577213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577213/commits/5b707fa5dad6ba4c9cd1f75db97c126b4587019e
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixtract/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixtract/package.nix b/pkgs/by-name/ni/nixtract/package.nix
index e3d0263f3c8a..dcfdbc4addb8 100644
--- a/pkgs/by-name/ni/nixtract/package.nix
+++ b/pkgs/by-name/ni/nixtract/package.nix
@@ -3,7 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  openssl,
+  aws-lc,
   stdenv,
   libiconv,
   nix,
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
-    openssl
+    aws-lc
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
