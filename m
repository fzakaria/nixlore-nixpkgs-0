From: "David Thievon" <david.thievon@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] config-store: add completions
Date: Sun, 15 Nov 2026 15:47:41 +0000
Message-ID: <588643.patch.a9e41bb70aff@nixpkgs.nixlore.dev>
In-Reply-To: <588643@nixpkgs.nixlore.dev>
References: <588643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588643/commits/a9e41bb70affbff880e3baec96870eda014e94f6
X-GitHub-Login: DOD-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/config-store/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/co/config-store/package.nix b/pkgs/by-name/co/config-store/package.nix
index cfd79810bf40..e94b56f8a2a2 100644
--- a/pkgs/by-name/co/config-store/package.nix
+++ b/pkgs/by-name/co/config-store/package.nix
@@ -3,11 +3,17 @@
   fetchFromGitHub,
   lib,
   sqlite,
+  stdenv,
+  installShellFiles,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "config-store";
   version = "1.0.1";
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   buildInputs = [
     sqlite
   ];
@@ -21,6 +27,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-cj71M3JLxrrKCBoHuoVvpNL59ZlWh5NCDQaJnZ3xhUA=";
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd config-store \
+      --bash <($out/bin/config-store completions bash) \
+      --fish <($out/bin/config-store completions fish) \
+      --zsh  <($out/bin/config-store completions zsh)
+  '';
+
   meta = {
     description = "Simple key-value store designed to be used from shell scripts written in Rust";
     homepage = "https://github.com/DOD-101/config-store";
