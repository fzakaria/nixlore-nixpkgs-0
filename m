From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cope: enable strictDeps
Date: Thu, 22 Oct 2026 21:47:03 +0000
Message-ID: <577542.patch.271ed7edc9b8@nixpkgs.nixlore.dev>
In-Reply-To: <577542@nixpkgs.nixlore.dev>
References: <577542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577542/commits/271ed7edc9b8802a75786246921e662b2b1f03c7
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
