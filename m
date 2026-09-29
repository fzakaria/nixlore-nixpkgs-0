From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] pulseaudio: replace preCheck with writableTmpDirAsHomeHook
Date: Tue, 29 Sep 2026 02:58:10 +0000
Message-ID: <568091.patch.3251407df1a6@nixpkgs.nixlore.dev>
In-Reply-To: <568091@nixpkgs.nixlore.dev>
References: <568091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568091/commits/3251407df1a6bf10970f9d2f24710989e2dfc15e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0d42d6f4117d286332336e6b89a8a44c50a9822a)
---
 pkgs/by-name/pu/pulseaudio/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index 8525548c415a..22a10dbc0ba8 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -38,6 +38,7 @@
   ninja,
   m4,
   wrapGAppsHook3,
+  writableTmpDirAsHomeHook,
   fetchpatch2,
   nixosTests,
 
@@ -241,9 +242,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   postInstall =
     lib.optionalString libOnly ''
