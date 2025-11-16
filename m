From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildstream: Add `passthru.updateScript` to package
Date: Sun, 16 Nov 2025 21:47:53 +0000
Message-ID: <462390.patch.76d3a326948a@nixpkgs.nixlore.dev>
In-Reply-To: <462390@nixpkgs.nixlore.dev>
References: <462390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462390/commits/76d3a326948a6cc7e5a3864298ad07e66d8d9397
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildstream/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
index e60f938a8dc2..cd9f2d3a1d1f 100644
--- a/pkgs/by-name/bu/buildstream/package.nix
+++ b/pkgs/by-name/bu/buildstream/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  nix-update-script,
 
   # buildInputs
   buildbox,
@@ -112,6 +113,8 @@ python3Packages.buildPythonApplication rec {
   versionCheckProgram = "${placeholder "out"}/bin/bst";
   versionCheckProgramArg = "--version";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Powerful software integration tool";
     downloadPage = "https://buildstream.build/install.html";
