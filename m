From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nxc-rs: fix build with system aws-lc
Date: Tue, 10 Nov 2026 22:59:57 +0000
Message-ID: <586447.patch.4027949ba21b@nixpkgs.nixlore.dev>
In-Reply-To: <586447@nixpkgs.nixlore.dev>
References: <586447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586447/commits/4027949ba21bce20135c2b0dc5a72646d770aff8
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nx/nxc-rs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nx/nxc-rs/package.nix b/pkgs/by-name/nx/nxc-rs/package.nix
index a8714fa851a7..7d61262db336 100644
--- a/pkgs/by-name/nx/nxc-rs/package.nix
+++ b/pkgs/by-name/nx/nxc-rs/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aws-lc,
   fetchFromGitHub,
   krb5,
   nix-update-script,
@@ -33,6 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     krb5
     openssl
     sqlite
