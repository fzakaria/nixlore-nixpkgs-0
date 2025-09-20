From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restish: 0.20.0 -> 0.21.0
Date: Sat, 20 Sep 2025 01:20:48 +0000
Message-ID: <444488.patch.9eb76e6d8777@nixpkgs.nixlore.dev>
In-Reply-To: <444488@nixpkgs.nixlore.dev>
References: <444488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444488/commits/9eb76e6d8777b9ff228ae734e60624f8e7cc3786
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/danielgtaylor/restish/compare/refs/tags/v0.20.0...refs/tags/v0.21.0

Changelog: https://github.com/danielgtaylor/restish/releases/tag/v0.21.0
---
 pkgs/by-name/re/restish/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/restish/package.nix b/pkgs/by-name/re/restish/package.nix
index 09c9a0eeac7a..d46bc3718038 100644
--- a/pkgs/by-name/re/restish/package.nix
+++ b/pkgs/by-name/re/restish/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule rec {
   pname = "restish";
-  version = "0.20.0";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "danielgtaylor";
     repo = "restish";
     tag = "v${version}";
-    hash = "sha256-a0ObgFgWEsLYjGmCCi/py2PADAWJ0By+AZ4wh+Yeam4=";
+    hash = "sha256-eLbeH6i+QbW59DMOHf83olrO8R7Ji975KkJKs621Xi0=";
   };
 
-  vendorHash = "sha256-qeArar0WnMACUnKBlC+PcFeJPzofwbK440A4M/rQ04U=";
+  vendorHash = "sha256-bO0z+LCiF/Dp0hKNulBmCgk16NzCCoY32P2/Ieq8y+c=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     xorg.libX11
@@ -41,6 +41,7 @@ buildGoModule rec {
 
   passthru.tests.version = testers.testVersion {
     package = restish;
+    command = "HOME=$(mktemp -d) restish --version";
   };
 
   meta = {
