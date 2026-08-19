From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] liquibase: add passthru test
Date: Wed, 19 Aug 2026 23:28:14 +0000
Message-ID: <554516.patch.4b04b1a0cd64@nixpkgs.nixlore.dev>
In-Reply-To: <554516@nixpkgs.nixlore.dev>
References: <554516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554516/commits/4b04b1a0cd6443dd5a4e0205280ca3e7e3020243
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`liquibase --version` works offline, so testers.testVersion gives
ofborg and nixpkgs-review something to run.

Assisted-by: Claude Code (Claude Fable 5)
---
 pkgs/by-name/li/liquibase/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/liquibase/package.nix b/pkgs/by-name/li/liquibase/package.nix
index 484bd5289d3b..4082e0009637 100644
--- a/pkgs/by-name/li/liquibase/package.nix
+++ b/pkgs/by-name/li/liquibase/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   nix-update-script,
+  testers,
   jre,
   makeWrapper,
   mysqlSupport ? true,
@@ -81,6 +82,8 @@ stdenv.mkDerivation (finalAttrs: {
   # release behind it -- so ask the release endpoint rather than the tags.
   passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
 
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+
   meta = {
     description = "Version Control for your database";
     mainProgram = "liquibase";
