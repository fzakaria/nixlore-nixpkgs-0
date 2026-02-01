From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] regal: use finalAttrs
Date: Sun, 01 Feb 2026 23:09:59 +0000
Message-ID: <486081.patch.f62ee725ee06@nixpkgs.nixlore.dev>
In-Reply-To: <486081@nixpkgs.nixlore.dev>
References: <486081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486081/commits/f62ee725ee06d3aa0400939d75cae85cdc737dd8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regal/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/re/regal/package.nix b/pkgs/by-name/re/regal/package.nix
index 9e5e6b6474a0..caf8ca8e0041 100644
--- a/pkgs/by-name/re/regal/package.nix
+++ b/pkgs/by-name/re/regal/package.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "regal";
   version = "0.38.1";
 
   src = fetchFromGitHub {
     owner = "open-policy-agent";
     repo = "regal";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-/WGZCwT9VJ5zjEmL4PZqPymaUJFaWzjbgq2KMBfl6uQ=";
   };
 
@@ -23,16 +23,16 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/open-policy-agent/regal/pkg/version.Version=${version}"
-    "-X github.com/open-policy-agent/regal/pkg/version.Commit=${version}"
+    "-X github.com/open-policy-agent/regal/pkg/version.Version=${finalAttrs.version}"
+    "-X github.com/open-policy-agent/regal/pkg/version.Commit=${finalAttrs.version}"
   ];
 
   meta = {
     description = "Linter and language server for Rego";
     mainProgram = "regal";
     homepage = "https://github.com/open-policy-agent/regal";
-    changelog = "https://github.com/open-policy-agent/regal/releases/tag/${src.rev}";
+    changelog = "https://github.com/open-policy-agent/regal/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ rinx ];
   };
-}
+})
