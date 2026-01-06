From: "9R" <git@9-r.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mainsail: fix build by pinning to nodejs_20
Date: Tue, 06 Jan 2026 18:40:25 +0000
Message-ID: <477516.patch.b21644b82283@nixpkgs.nixlore.dev>
In-Reply-To: <477516@nixpkgs.nixlore.dev>
References: <477516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477516/commits/b21644b8228397503609b94acde52a0318e5da3e
X-GitHub-Login: 9R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mainsail/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/mainsail/package.nix b/pkgs/by-name/ma/mainsail/package.nix
index 36a2ace37bb2..020d336e30de 100644
--- a/pkgs/by-name/ma/mainsail/package.nix
+++ b/pkgs/by-name/ma/mainsail/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  nodejs_20,
 }:
 
 buildNpmPackage rec {
@@ -17,6 +18,8 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-8rUhDo1l0oLENWwy56UzwlSGIBJtTPsH6w5OX8tnp6U=";
 
+  nodejs = nodejs_20;
+
   # Prevent Cypress binary download.
   CYPRESS_INSTALL_BINARY = 0;
 
