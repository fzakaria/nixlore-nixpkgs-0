From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kache: add update script
Date: Fri, 09 Oct 2026 11:57:36 +0000
Message-ID: <572101.patch.aeb7c41315d9@nixpkgs.nixlore.dev>
In-Reply-To: <572101@nixpkgs.nixlore.dev>
References: <572101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572101/commits/aeb7c41315d97488481f23c4341c0adafa9809b4
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kache/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ka/kache/package.nix b/pkgs/by-name/ka/kache/package.nix
index c1438cb9ef9e..6bd62f136531 100644
--- a/pkgs/by-name/ka/kache/package.nix
+++ b/pkgs/by-name/ka/kache/package.nix
@@ -2,6 +2,7 @@
   cacert,
   fetchFromGitHub,
   lib,
+  nix-update-script,
   rustPlatform,
   stdenv,
   versionCheckHook,
@@ -63,6 +64,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     touch "$shims/bin/.kache-shims"
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Zero-copy, content-addressed build cache for Rust, C/C++ and more";
     homepage = "https://github.com/kunobi-ninja/kache";
