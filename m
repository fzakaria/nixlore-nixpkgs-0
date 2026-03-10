From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goreleaser: move to finalAttrs
Date: Tue, 10 Mar 2026 06:34:31 +0000
Message-ID: <498467.patch.58f10dfe2c1e@nixpkgs.nixlore.dev>
In-Reply-To: <498467@nixpkgs.nixlore.dev>
References: <498467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498467/commits/58f10dfe2c1eb7c8b6172a9352f78922ab224a56
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goreleaser/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/goreleaser/package.nix b/pkgs/by-name/go/goreleaser/package.nix
index 34dc1de2ff8a..c290c94dad01 100644
--- a/pkgs/by-name/go/goreleaser/package.nix
+++ b/pkgs/by-name/go/goreleaser/package.nix
@@ -8,14 +8,14 @@
   testers,
   goreleaser,
 }:
-buildGo126Module rec {
+buildGo126Module (finalAttrs: {
   pname = "goreleaser";
   version = "2.14.3";
 
   src = fetchFromGitHub {
     owner = "goreleaser";
     repo = "goreleaser";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-2zG7B6d+NZ1XJrObCfgBZyin5JDv6hKlvZ8C4ckAJ8Q=";
   };
 
@@ -24,7 +24,7 @@ buildGo126Module rec {
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=${version}"
+    "-X main.version=${finalAttrs.version}"
     "-X main.builtBy=nixpkgs"
   ];
 
@@ -53,7 +53,7 @@ buildGo126Module rec {
   passthru.tests.version = testers.testVersion {
     package = goreleaser;
     command = "goreleaser -v";
-    inherit version;
+    inherit (finalAttrs) version;
   };
 
   meta = {
@@ -67,4 +67,4 @@ buildGo126Module rec {
     license = lib.licenses.mit;
     mainProgram = "goreleaser";
   };
-}
+})
