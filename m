From: "Neo" <chojs990222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] concord-tui: 2.6.4 -> 2.7.0
Date: Tue, 10 Nov 2026 02:05:54 +0000
Message-ID: <585866.patch.683c30ca0036@nixpkgs.nixlore.dev>
In-Reply-To: <585866@nixpkgs.nixlore.dev>
References: <585866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585866/commits/683c30ca0036e748e3b4951e77942fbf414135e6
X-GitHub-Login: chojs23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/concord-tui/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/concord-tui/package.nix b/pkgs/by-name/co/concord-tui/package.nix
index dfdc0bc4a2b1..2e26cdd9a500 100644
--- a/pkgs/by-name/co/concord-tui/package.nix
+++ b/pkgs/by-name/co/concord-tui/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   cacert,
   cmake,
+  git,
   pkg-config,
   makeWrapper,
   nasm,
@@ -17,30 +18,33 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "concord-tui";
-  version = "2.6.4";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "chojs23";
     repo = "concord";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RvxNXlwCF6ER4crGdAHpc7qFLGGyU92pmfgWVLuF/XM=";
+    hash = "sha256-Ck5BE1U5vajr0nE2KDeTfWZg1xBDbs0yCnpMZTIt/pU=";
   };
 
-  cargoHash = "sha256-wAG8il84ArySdlZnF66YiCP1DK5S1Pl39h1J0AQ48/I=";
+  cargoHash = "sha256-rupp7IH/90/QHwK4gmYPQDdlsNOwXGYiwL7ODEdUZDE=";
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = [
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     pipewire
     libva
     mesa
-    zstd
   ];
   nativeBuildInputs = [
     cmake
+    git
     pkg-config
+    rustPlatform.bindgenHook
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    rustPlatform.bindgenHook
     makeWrapper
   ]
   ++ lib.optionals stdenv.hostPlatform.isx86_64 [ nasm ];
