From: "Louis Thevenet" <louis.tvnt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utpm: 0-unstable-2024-12-17 -> 0.2.0
Date: Wed, 06 Aug 2025 11:19:01 +0000
Message-ID: <431420.patch.bdb07037deb8@nixpkgs.nixlore.dev>
In-Reply-To: <431420@nixpkgs.nixlore.dev>
References: <431420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431420/commits/bdb07037deb87090698282136c1a3870edf57f47
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/utpm/package.nix | 33 ++++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ut/utpm/package.nix b/pkgs/by-name/ut/utpm/package.nix
index 847ea3efdf2c..379164d74741 100644
--- a/pkgs/by-name/ut/utpm/package.nix
+++ b/pkgs/by-name/ut/utpm/package.nix
@@ -4,20 +4,23 @@
   rustPlatform,
   openssl,
   pkg-config,
+  stdenv,
+  buildPackages,
+  installShellFiles,
 }:
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "utpm";
-  version = "0-unstable-2024-12-17";
-
-  cargoHash = "sha256-fqGxor2PgsQemnPNoZkgNUNc7yRg2eqHTLzJAVpt6+8=";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "Thumuss";
     repo = "utpm";
-    rev = "6c2cabc8e7e696ea129f55aa7732a6be63bc2319";
-    hash = "sha256-uuET0BG2kBFEEWSSZ35h6+tnqTTjEHOP50GR3IkL+CE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NlH+fPkTNqaQc2BrjerktnKS2L731K9G3z+N2xdx3kg=";
   };
 
+  cargoHash = "sha256-WR9LD5HjLgh9jirnjTc6BeNg8KjVZI+DuJRYEbN3tmE=";
+
   env.OPENSSL_NO_VENDOR = 1;
 
   buildInputs = [
@@ -25,9 +28,23 @@ rustPlatform.buildRustPackage {
   ];
   nativeBuildInputs = [
     pkg-config
+    installShellFiles
   ];
 
-  doCheck = false; # no tests
+  postInstall =
+    let
+      utpm =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          placeholder "out"
+        else
+          buildPackages.utpm;
+    in
+    ''
+      installShellCompletion --cmd utpm \
+        --bash <(${utpm}/bin/utpm generate bash) \
+        --fish <(${utpm}/bin/utpm generate fish) \
+        --zsh <(${utpm}/bin/utpm generate zsh)
+    '';
 
   meta = {
     description = "Package manager for typst";
@@ -41,4 +58,4 @@ rustPlatform.buildRustPackage {
     mainProgram = "utpm";
     maintainers = with lib.maintainers; [ louis-thevenet ];
   };
-}
+})
