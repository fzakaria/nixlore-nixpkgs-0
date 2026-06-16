From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nmstate: clean up vendor tarball usage
Date: Tue, 16 Jun 2026 01:09:47 +0000
Message-ID: <532152.patch.6b272758c3a9@nixpkgs.nixlore.dev>
In-Reply-To: <532152@nixpkgs.nixlore.dev>
References: <532152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532152/commits/6b272758c3a9912e8b43397db1321eb359ece60b
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmstate/package.nix | 37 +++++++++++++----------------
 1 file changed, 17 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/nm/nmstate/package.nix b/pkgs/by-name/nm/nmstate/package.nix
index c6814571555e..fc5fe1b77e34 100644
--- a/pkgs/by-name/nm/nmstate/package.nix
+++ b/pkgs/by-name/nm/nmstate/package.nix
@@ -10,32 +10,29 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nmstate";
   version = "2.2.57";
 
-  srcs = [
-    (fetchFromGitHub {
-      owner = "nmstate";
-      repo = "nmstate";
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-7X51XmoSwlIrbsdJFfTQ23bhO3bitkHXOObL6JaGpvI=";
-    })
-    (fetchurl {
-      url = "https://github.com/nmstate/nmstate/releases/download/v${finalAttrs.version}/nmstate-vendor-${finalAttrs.version}.tar.xz";
-      hash = "sha256-stOHNezPLPjSrt/f3HmhqWMxSaSfOh/hYVGB2+l8Pb4=";
-    })
-  ];
-  sourceRoot = ".";
-  postUnpack = ''
-    mv vendor source/rust/
-    cd source
-  '';
+  src = fetchFromGitHub {
+    owner = "nmstate";
+    repo = "nmstate";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7X51XmoSwlIrbsdJFfTQ23bhO3bitkHXOObL6JaGpvI=";
+  };
 
-  postPatch = ''
-    substituteInPlace packaging/nmstate.service --replace-fail /usr/bin $out/bin
-  '';
+  vendorTarball = fetchurl {
+    url = "https://github.com/nmstate/nmstate/releases/download/v${finalAttrs.version}/nmstate-vendor-${finalAttrs.version}.tar.xz";
+    hash = "sha256-stOHNezPLPjSrt/f3HmhqWMxSaSfOh/hYVGB2+l8Pb4=";
+  };
 
   cargoRoot = "rust";
   buildAndTestSubdir = finalAttrs.cargoRoot;
   cargoVendorDir = "vendor";
 
+  postPatch = ''
+    # the tarball has a directory called "vendor" in it
+    tar xf "$vendorTarball" -C "$cargoRoot"
+
+    substituteInPlace packaging/nmstate.service --replace-fail /usr/bin $out/bin
+  '';
+
   nativeBuildInputs = [
     libfaketime
   ];
