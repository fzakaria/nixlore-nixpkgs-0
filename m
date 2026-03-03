From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opus-tools: switch to fetchFromGitLab
Date: Tue, 03 Mar 2026 19:59:37 +0000
Message-ID: <496318.patch.3ee93f5d52fe@nixpkgs.nixlore.dev>
In-Reply-To: <496318@nixpkgs.nixlore.dev>
References: <496318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496318/commits/3ee93f5d52fe30a17b75c7afca2d2e4d0e41736a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For consistency with `libopusenc`.
---
 pkgs/by-name/op/opus-tools/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/opus-tools/package.nix b/pkgs/by-name/op/opus-tools/package.nix
index bc3777f9d541..eea7db950cc0 100644
--- a/pkgs/by-name/op/opus-tools/package.nix
+++ b/pkgs/by-name/op/opus-tools/package.nix
@@ -1,9 +1,10 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitLab,
   libogg,
   libao,
+  autoreconfHook,
   pkg-config,
   flac,
   opusfile,
@@ -15,12 +16,21 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "opus-tools";
   version = "0.2";
 
-  src = fetchurl {
-    url = "https://downloads.xiph.org/releases/opus/opus-tools-${finalAttrs.version}.tar.gz";
-    sha256 = "11pzl27s4vcz4m18ch72nivbhww2zmzn56wspb7rll1y1nq6rrdl";
+  src = fetchFromGitLab {
+    domain = "gitlab.xiph.org";
+    owner = "xiph";
+    repo = "opus-tools";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Tr+xvZKu1nuachgN7GXwqFyJYPQ/sWqaVJQHWhLAt+k=";
   };
+  postPatch = ''
+    echo 'PACKAGE_VERSION="${finalAttrs.version}"' > package_version
+  '';
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
   buildInputs = [
     libogg
     libao
