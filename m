From: "Jon Bergerandi" <jonbergerandi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] browserpass: 3.1.0 -> 3.1.2
Date: Wed, 07 Oct 2026 09:48:13 +0000
Message-ID: <571237.patch.92da1cf55b71@nixpkgs.nixlore.dev>
In-Reply-To: <571237@nixpkgs.nixlore.dev>
References: <571237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571237/commits/92da1cf55b712e21bd39524c1a4c5f6fc1445821
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/browserpass/browserpass-native/compare/3.1.0...v3.1.2

Upstream tags are now prefixed with v. The 3.1.2 tag still imports its
own packages through the pre-v3 module path, so it builds the pinned
3.1.0 sources; apply the upstream fix for that.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/br/browserpass/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/br/browserpass/package.nix b/pkgs/by-name/br/browserpass/package.nix
index 24138be165e7..b78673969c36 100644
--- a/pkgs/by-name/br/browserpass/package.nix
+++ b/pkgs/by-name/br/browserpass/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
+  fetchpatch,
   gnupg,
   makeWrapper,
   autoPatchelfHook,
@@ -12,21 +13,31 @@
 
 buildGoModule (finalAttrs: {
   pname = "browserpass";
-  version = "3.1.0";
+  version = "3.1.2";
 
   src = fetchFromGitHub {
     owner = "browserpass";
     repo = "browserpass-native";
-    tag = finalAttrs.version;
-    sha256 = "sha256-UZzOPRRiCUIG7uSSp9AEPMDN/+4cgyK47RhrI8oUx8U=";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-zsp5OrzTNLfYkAdg5Ru5FMXMVSPCLAUBAF6QLM+qU/c=";
   };
 
+  patches = [
+    # The 3.1.2 tag still imports its own packages through the old module
+    # path, so it builds the pinned 3.1.0 sources and reports that version.
+    (fetchpatch {
+      name = "use-v3-module-path-for-local-imports.patch";
+      url = "https://github.com/browserpass/browserpass-native/commit/da47c6a817ed3d6e7302979a6d3088446e4c6e1e.patch";
+      hash = "sha256-TzrzQ6ViKf539HTgYu7DFDOVfjU72+2W0h7VRxjabuE=";
+    })
+  ];
+
   nativeBuildInputs = [
     makeWrapper
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
 
-  vendorHash = "sha256-CjuH4ANP2bJDeA+o+1j+obbtk5/NVLet/OFS3Rms4r0=";
+  vendorHash = "sha256-Fy1AMCjEVE8+niwmLYVII63qSJLavQRgcK8RXaAkF+s=";
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
