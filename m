From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsncd: add --version-regex to updateScript
Date: Thu, 28 May 2026 11:12:50 +0000
Message-ID: <525177.patch.f07e336c3f7b@nixpkgs.nixlore.dev>
In-Reply-To: <525177@nixpkgs.nixlore.dev>
References: <525177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525177/commits/f07e336c3f7b617b72503e4d065803ce7b60cfb6
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream tagged a .1.5.2 version (with a trailing dot), and r-ryantm
keeps sending PRs to bump to that.

Set --version-regex of nix-update-script to hopefully prevent it from
doing this.

See https://github.com/twosigma/nsncd/issues/202
See https://github.com/NixOS/nixpkgs/pull/518824
Closes https://github.com/NixOS/nixpkgs/pull/524808
---
 pkgs/by-name/ns/nsncd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ns/nsncd/package.nix b/pkgs/by-name/ns/nsncd/package.nix
index 76a044ea6c39..ce5f7ef6fd0f 100644
--- a/pkgs/by-name/ns/nsncd/package.nix
+++ b/pkgs/by-name/ns/nsncd/package.nix
@@ -56,6 +56,6 @@ rustPlatform.buildRustPackage {
 
   passthru = {
     tests.nscd = nixosTests.nscd;
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script { extraArgs = [ "--version-regex=^v([0-9][0-9.]+)$" ]; };
   };
 }
