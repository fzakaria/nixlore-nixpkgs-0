From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-plumbing: fix build with system libgit2 and sqlite
Date: Tue, 10 Nov 2026 20:26:20 +0000
Message-ID: <586369.patch.2567c49cd780@nixpkgs.nixlore.dev>
In-Reply-To: <586369@nixpkgs.nixlore.dev>
References: <586369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586369/commits/2567c49cd780a04d42deda62a9a1ed7b0b51b555
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-plumbing/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-plumbing/package.nix b/pkgs/by-name/ca/cargo-plumbing/package.nix
index 16ee3baaf3d9..218d009d68da 100644
--- a/pkgs/by-name/ca/cargo-plumbing/package.nix
+++ b/pkgs/by-name/ca/cargo-plumbing/package.nix
@@ -4,7 +4,9 @@
   fetchFromGitHub,
   stdenvNoCC,
   pkg-config,
+  libgit2,
   openssl,
+  sqlite,
   nix-update-script,
 }:
 
@@ -23,7 +25,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    libgit2
+    openssl
+    sqlite
+  ];
 
   passthru.updateScript = nix-update-script { };
 
