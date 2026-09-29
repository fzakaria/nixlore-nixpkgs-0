From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] pulseaudio: put udevCheckHook in nativeCheckInputs and gate
Date: Tue, 29 Sep 2026 02:58:13 +0000
Message-ID: <568091.patch.e9f5f9b4d3de@nixpkgs.nixlore.dev>
In-Reply-To: <568091@nixpkgs.nixlore.dev>
References: <568091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568091/commits/e9f5f9b4d3de2a3eac0fac97666fe39d39990eb5
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 291fb421bf3e9e7279ae209a4e4394969a9855fc)
---
 pkgs/by-name/pu/pulseaudio/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index 21ca8732fd79..fc297aef4967 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -125,7 +125,6 @@ stdenv.mkDerivation (finalAttrs: {
     perlPackages.perl
     perlPackages.XMLParser
     m4
-    udevCheckHook
   ]
   ++ lib.optionals (!libOnly && glibSupport) [ glib ]
   # gstreamer plugin discovery requires wrapping
@@ -245,7 +244,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
-  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+  ] ++ lib.optionals (udevSupport && !libOnly) [
+    udevCheckHook
+  ];
 
   postInstall =
     lib.optionalString libOnly ''
