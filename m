From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/41] cope: enable strictDeps
Date: Mon, 26 Oct 2026 11:58:43 +0000
Message-ID: <579193.patch.87e244441634@nixpkgs.nixlore.dev>
In-Reply-To: <579193@nixpkgs.nixlore.dev>
References: <579193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579193/commits/87e2444416348ba201d3426899e072e3f0699944
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cope/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cope/package.nix b/pkgs/by-name/co/cope/package.nix
index 90e296b853c7..ccdcf8f3a3c4 100644
--- a/pkgs/by-name/co/cope/package.nix
+++ b/pkgs/by-name/co/cope/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   perlPackages,
   makeWrapper,
+  bashNonInteractive,
 }:
 perlPackages.buildPerlPackage {
   pname = "cope";
@@ -22,7 +23,10 @@ perlPackages.buildPerlPackage {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  buildInputs = with perlPackages; [
+  buildInputs = [
+    bashNonInteractive
+  ]
+  ++ (with perlPackages; [
     EnvPath
     ExporterTiny
     FileShareDir
@@ -31,7 +35,9 @@ perlPackages.buildPerlPackage {
     ListMoreUtils
     RegexpCommon
     RegexpIPv6
-  ];
+  ]);
+
+  strictDeps = true;
 
   postInstall =
     let
