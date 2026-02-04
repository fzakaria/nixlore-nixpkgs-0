From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-exploitdb: migrate to finalAttrs
Date: Wed, 04 Feb 2026 01:34:14 +0000
Message-ID: <486792.patch.600ac67ded7d@nixpkgs.nixlore.dev>
In-Reply-To: <486792@nixpkgs.nixlore.dev>
References: <486792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486792/commits/600ac67ded7d17a6637a789bc481b302e7bf2fc9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-exploitdb/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/go-exploitdb/package.nix b/pkgs/by-name/go/go-exploitdb/package.nix
index bf6f4ee33fb4..973ad80e3898 100644
--- a/pkgs/by-name/go/go-exploitdb/package.nix
+++ b/pkgs/by-name/go/go-exploitdb/package.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "go-exploitdb";
   version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "vulsio";
     repo = "go-exploitdb";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-sPBFFhQ9z5ecJMnys9U7QDaBVSEKm9V8jka19d1Eafg=";
   };
 
@@ -20,15 +20,15 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X=github.com/vulsio/go-exploitdb/config.Version=${version}"
+    "-X=github.com/vulsio/go-exploitdb/config.Version=${finalAttrs.version}"
   ];
 
   meta = {
     description = "Tool for searching Exploits from Exploit Databases, etc";
     mainProgram = "go-exploitdb";
     homepage = "https://github.com/vulsio/go-exploitdb";
-    changelog = "https://github.com/vulsio/go-exploitdb/releases/tag/v${version}";
+    changelog = "https://github.com/vulsio/go-exploitdb/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
