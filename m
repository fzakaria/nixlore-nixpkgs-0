From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] srt: enable strictDeps
Date: Mon, 31 Aug 2026 09:42:21 +0000
Message-ID: <558318.patch.f3dedf6799fb@nixpkgs.nixlore.dev>
In-Reply-To: <558318@nixpkgs.nixlore.dev>
References: <558318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558318/commits/f3dedf6799fb0175e74ed372e120b3221af51272
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srt/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sr/srt/package.nix b/pkgs/by-name/sr/srt/package.nix
index 6dc2f322e407..d8093826bbe9 100644
--- a/pkgs/by-name/sr/srt/package.nix
+++ b/pkgs/by-name/sr/srt/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  bashNonInteractive,
   openssl,
   windows,
 }:
@@ -21,12 +22,15 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
+    bashNonInteractive
     openssl
   ]
   ++ lib.optionals stdenv.hostPlatform.isMinGW [
     windows.pthreads
   ];
 
+  strictDeps = true;
+
   patches = [
   ]
   ++ lib.optionals stdenv.hostPlatform.isMinGW [
