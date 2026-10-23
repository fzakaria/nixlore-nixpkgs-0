From: "Redger Xu" <redgerxu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] concord-tui: 2.5.17 -> 2.6.3
Date: Fri, 23 Oct 2026 16:40:27 +0000
Message-ID: <577941.patch.3943595effa8@nixpkgs.nixlore.dev>
In-Reply-To: <577941@nixpkgs.nixlore.dev>
References: <577941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577941/commits/3943595effa83b0797bac32b1db2a711de1ee3d3
X-GitHub-Login: regarager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/concord-tui/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/concord-tui/package.nix b/pkgs/by-name/co/concord-tui/package.nix
index 43d4af1224b8..262f02a9a03f 100644
--- a/pkgs/by-name/co/concord-tui/package.nix
+++ b/pkgs/by-name/co/concord-tui/package.nix
@@ -1,6 +1,7 @@
 {
   rustPlatform,
   fetchFromGitHub,
+  cacert,
   cmake,
   pkg-config,
   makeWrapper,
@@ -15,16 +16,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "concord-tui";
-  version = "2.5.17";
+  version = "2.6.3";
 
   src = fetchFromGitHub {
     owner = "chojs23";
     repo = "concord";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W/kpLLz9W9e5f4ja85MeaUGHGpOqiZmRIL4rmBvnT0Y=";
+    hash = "sha256-B0bIwhU/hOIqap3nRwWXQUB4UvXqQs+PDwfaiSBOaA8=";
   };
 
-  cargoHash = "sha256-7YdNA6UPVaMT3vC6c91e4vnPN7q1p93ezI0PkNHpIME=";
+  cargoHash = "sha256-ovHqPjnkPUbulFmnnePJemBhwJZbqjNCMtUqRTWPv1U=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
@@ -42,6 +43,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isx86_64 [ nasm ];
 
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [ cacert ];
+
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     wrapProgram "$out/bin/concord" \
       --set-default PIPEWIRE_CONFIG_DIR "${pipewire}/share/pipewire"
