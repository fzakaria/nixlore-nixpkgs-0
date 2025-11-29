From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] oha: Add versionCheckHook
Date: Sat, 29 Nov 2025 19:36:32 +0000
Message-ID: <466352.patch.6908641943e7@nixpkgs.nixlore.dev>
In-Reply-To: <466352@nixpkgs.nixlore.dev>
References: <466352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466352/commits/6908641943e7c74af53f9786cd96ece591df39ed
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oha/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/oh/oha/package.nix b/pkgs/by-name/oh/oha/package.nix
index 54a74f26c943..72e0880daf9b 100644
--- a/pkgs/by-name/oh/oha/package.nix
+++ b/pkgs/by-name/oh/oha/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   openssl,
   rust-jemalloc-sys,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -33,6 +34,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # tests don't work inside the sandbox
   doCheck = false;
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   meta = {
     description = "HTTP load generator inspired by rakyll/hey with tui animation";
     homepage = "https://github.com/hatoo/oha";
