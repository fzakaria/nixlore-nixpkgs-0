From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fq: install man page
Date: Wed, 26 Aug 2026 14:36:38 +0000
Message-ID: <556751.patch.7cecd86e55bb@nixpkgs.nixlore.dev>
In-Reply-To: <556751@nixpkgs.nixlore.dev>
References: <556751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556751/commits/7cecd86e55bbfad44524c4d96c461ea881825c58
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fq/fq/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fq/fq/package.nix b/pkgs/by-name/fq/fq/package.nix
index b21f54a09381..60824570a2b4 100644
--- a/pkgs/by-name/fq/fq/package.nix
+++ b/pkgs/by-name/fq/fq/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   fq,
+  installShellFiles,
   testers,
 }:
 
@@ -27,6 +28,10 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "." ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = "installManPage doc/fq.1";
+
   passthru.tests = testers.testVersion { package = fq; };
 
   meta = {
