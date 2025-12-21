From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bstone: 1.2.16 -> 1.3.1
Date: Sun, 21 Dec 2025 19:08:51 +0000
Message-ID: <473058.patch.c76da2003eb5@nixpkgs.nixlore.dev>
In-Reply-To: <473058@nixpkgs.nixlore.dev>
References: <473058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473058/commits/c76da2003eb5d14cf16b04ee4ccf7cd20da62641
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bstone/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bs/bstone/package.nix b/pkgs/by-name/bs/bstone/package.nix
index d49537671f82..6d415d9e2679 100644
--- a/pkgs/by-name/bs/bstone/package.nix
+++ b/pkgs/by-name/bs/bstone/package.nix
@@ -3,32 +3,39 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  makeWrapper,
   sdl2-compat,
+  vulkan-loader,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bstone";
-  version = "1.2.16";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "bibendovsky";
     repo = "bstone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6BNIMBbLBcQoVx5lnUz14viAvBcFjoZLY8c30EgcvKQ=";
+    hash = "sha256-VF5jvBO6KRxCA+nE+IYiSCh2L+iS1jH5eQPkuORu5Ek=";
   };
 
   nativeBuildInputs = [
     cmake
+    makeWrapper
   ];
 
   buildInputs = [
     sdl2-compat
+    vulkan-loader
   ];
 
   postInstall = ''
     mkdir -p $out/{bin,share/bibendovsky/bstone}
     mv $out/bstone $out/bin
     mv $out/*.txt $out/share/bibendovsky/bstone
+
+    wrapProgram $out/bin/bstone \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
   '';
 
   meta = {
