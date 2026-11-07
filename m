From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sngrep: 1.8.4 -> 1.9.0
Date: Sat, 07 Nov 2026 16:46:42 +0000
Message-ID: <584569.patch.50e8abc53336@nixpkgs.nixlore.dev>
In-Reply-To: <584569@nixpkgs.nixlore.dev>
References: <584569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584569/commits/50e8abc533361035e4455ce8dc6056a7b032052a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98b086426f2188a88684deb61806f370b2b591cb)
---
 pkgs/by-name/sn/sngrep/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sn/sngrep/package.nix b/pkgs/by-name/sn/sngrep/package.nix
index a047885fc73f..db161f3dec48 100644
--- a/pkgs/by-name/sn/sngrep/package.nix
+++ b/pkgs/by-name/sn/sngrep/package.nix
@@ -10,18 +10,17 @@
   openssl,
   pcre2,
   pkg-config,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sngrep";
-  version = "1.8.4";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "irontec";
     repo = "sngrep";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-tKIyU8W6Jvp0hoegCpOOIsJkMfEEtmfv9Se7VIQ7hVo=";
+    hash = "sha256-g+YHa69CJNndWqmtLSH6K0U1QOG5AQLxDPoApZXfhKE=";
   };
 
   nativeBuildInputs = [
@@ -47,13 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
-    # TODO: Remove this patch when updating to version 1.8.5
-    (fetchpatch {
-      name = "CVE-2026-90558.patch";
-      url = "https://github.com/irontec/sngrep/commit/1ff74ee3ab5ff280e8ba976aa8c744dca57eb35b.patch";
-      hash = "sha256-QizEvKztbosj3GoRtG9yxeqTglyBNLuuOmPF92XU7BE=";
-    })
-
     ./fix-sng_strncpy-declaration.patch
   ];
 
