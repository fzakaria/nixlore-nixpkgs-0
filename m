From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [Backport release-25.05] buildstream: Add `passthru.updateScript` to package
Date: Thu, 20 Nov 2025 17:38:18 +0000
Message-ID: <463528.patch.751b8ebf0ec5@nixpkgs.nixlore.dev>
In-Reply-To: <463528@nixpkgs.nixlore.dev>
References: <463528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463528/commits/751b8ebf0ec52da3a91ab7ecd7672678595ee50a
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting https://github.com/NixOS/nixpkgs/pull/462390 from master to
release-25.05.

The automatic workflow by the @nixpkgs-ci bot failed to run on its own.
---
 pkgs/by-name/bu/buildstream/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
index 21373e5e8914..60fb6d9d51f3 100644
--- a/pkgs/by-name/bu/buildstream/package.nix
+++ b/pkgs/by-name/bu/buildstream/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  nix-update-script,
 
   # buildInputs
   buildbox,
@@ -104,6 +105,8 @@ python3Packages.buildPythonApplication rec {
   versionCheckProgram = "${placeholder "out"}/bin/bst";
   versionCheckProgramArg = "--version";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Powerful software integration tool";
     downloadPage = "https://buildstream.build/install.html";
