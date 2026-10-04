From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/38] php86Extensions.pdlib: mark broken
Date: Sun, 04 Oct 2026 22:07:56 +0000
Message-ID: <570303.patch.2a9ec6eab465@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303/commits/2a9ec6eab465737827bf06fc92c3b4651382201c
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1bf6babb146d9fcc030d620673eff2f5066d1543)
---
 pkgs/development/php-packages/pdlib/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/php-packages/pdlib/default.nix b/pkgs/development/php-packages/pdlib/default.nix
index faa1d792b016..ce7c820bb800 100644
--- a/pkgs/development/php-packages/pdlib/default.nix
+++ b/pkgs/development/php-packages/pdlib/default.nix
@@ -2,6 +2,7 @@
   buildPecl,
   fetchFromGitHub,
   lib,
+  php,
   pkg-config,
   dlib,
 }:
@@ -23,6 +24,7 @@ buildPecl {
   buildInputs = [ (dlib.override { guiSupport = true; }) ];
 
   meta = {
+    broken = lib.versionAtLeast php.version "8.6";
     description = "PHP extension for Dlib";
     license = lib.licenses.mit;
     homepage = "https://github.com/goodspb/pdlib";
