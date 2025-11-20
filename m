From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [25.05] buildstream: Add `passthru.updateScript` to package
Date: Thu, 20 Nov 2025 17:48:23 +0000
Message-ID: <463529.patch.283fa4710cfb@nixpkgs.nixlore.dev>
In-Reply-To: <463529@nixpkgs.nixlore.dev>
References: <463529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463529/commits/283fa4710cfb725ee3e606a06544f7c128b86374
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting #462390 from master to release-25.05.

The automatic workflow by the @nixpkgs-ci bot failed to run on its own.

I originally attempted this in
https://github.com/NixOS/nixpkgs/pull/463528, but it went wrong, and
this PR is a fresh attempt.

(cherry picked from commit 76d3a326948a6cc7e5a3864298ad07e66d8d9397)
---
 pkgs/by-name/bu/buildstream/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
index 47c84a04cdc3..652bb70ede84 100644
--- a/pkgs/by-name/bu/buildstream/package.nix
+++ b/pkgs/by-name/bu/buildstream/package.nix
@@ -3,6 +3,7 @@
   python3Packages,
   fetchFromGitHub,
   fetchpatch,
+  nix-update-script,
 
   # buildInputs
   buildbox,
@@ -129,6 +130,8 @@ python3Packages.buildPythonApplication rec {
   versionCheckProgram = "${placeholder "out"}/bin/bst";
   versionCheckProgramArg = "--version";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Powerful software integration tool";
     downloadPage = "https://buildstream.build/install.html";
