From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] libpff: 20231205 -> 20260926
Date: Sat, 03 Oct 2026 09:52:41 +0000
Message-ID: <569727.patch.0cf2baeefcf3@nixpkgs.nixlore.dev>
In-Reply-To: <569727@nixpkgs.nixlore.dev>
References: <569727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569727/commits/0cf2baeefcf3386058651827bce8330b06853036
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpff/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libpff/package.nix b/pkgs/by-name/li/libpff/package.nix
index dbc9b5d40f3d..e343a59bc4a2 100644
--- a/pkgs/by-name/li/libpff/package.nix
+++ b/pkgs/by-name/li/libpff/package.nix
@@ -8,17 +8,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libpff";
-  version = "20231205";
+  version = "20260926";
 
+  # fetchFromGitHub is not used because they're pre-processing the code before
+  # pushing the zip to releases (something to do with Microsoft vcprojs).
+  # If we don't do fetchzip, it won't compile.
   src = fetchzip {
     url = "https://github.com/libyal/libpff/releases/download/${finalAttrs.version}/libpff-alpha-${finalAttrs.version}.tar.gz";
-    hash = "sha256-VrdfZRC2iwTfv3YrObQvIH9QZPTi9pUQoAyUcBVJyes=";
+    hash = "sha256-4lddoTUBmGXBFx1fvuki0IYxpal+pR6JC808ctFcckw=";
   };
 
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
   ];
+
   outputs = [
     "bin"
     "dev"
