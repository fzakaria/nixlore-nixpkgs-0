From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rawtherapee: fix darwin build
Date: Fri, 30 Oct 2026 23:32:13 +0000
Message-ID: <581189.patch.d3bc02863870@nixpkgs.nixlore.dev>
In-Reply-To: <581189@nixpkgs.nixlore.dev>
References: <581189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581189/commits/d3bc02863870d3e95fac1e96e7e78a4fef9984d0
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SELinux specific dependencies should only be included in the derivation
inputs for linux builds
---
 pkgs/by-name/ra/rawtherapee/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rawtherapee/package.nix b/pkgs/by-name/ra/rawtherapee/package.nix
index 2e6dae849f91..768456e5e13d 100644
--- a/pkgs/by-name/ra/rawtherapee/package.nix
+++ b/pkgs/by-name/ra/rawtherapee/package.nix
@@ -72,8 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     util-linux
-    libselinux
-    libsepol
     lerc
     libthai
     libdatrie
@@ -100,6 +98,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libcanberra-gtk3
+    libselinux
+    libsepol
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     gtk-mac-integration
