From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] dotnetCorePackages.sigtool: 0.1.3 -> 0.2.3
Date: Thu, 19 Nov 2026 18:17:14 +0000
Message-ID: <590548.patch.74881649e033@nixpkgs.nixlore.dev>
In-Reply-To: <590548@nixpkgs.nixlore.dev>
References: <590548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590548/commits/74881649e0339a4eeb449ff48abd2a23fffd652b
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d0d80ceb4226de6636a86d194866f20dc7c14628)
---
 pkgs/development/compilers/dotnet/sigtool.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/sigtool.nix b/pkgs/development/compilers/dotnet/sigtool.nix
index 6d45a76c1699..97a520311866 100644
--- a/pkgs/development/compilers/dotnet/sigtool.nix
+++ b/pkgs/development/compilers/dotnet/sigtool.nix
@@ -2,19 +2,28 @@
   cctools,
   darwin,
   fetchFromGitHub,
+  libplist,
   makeWrapper,
 }:
 
-darwin.sigtool.overrideAttrs (old: {
+darwin.sigtool.overrideAttrs (old: rec {
   # this is a fork of sigtool that supports -v and --remove-signature, which are
   # used by the dotnet sdk
+  version = "0.2.3-new-commands";
+
   src = fetchFromGitHub {
     owner = "corngood";
     repo = "sigtool";
-    rev = "new-commands";
-    sha256 = "sha256-EVM5ZG3sAHrIXuWrnqA9/4pDkJOpWCeBUl5fh0mkK4k=";
+    rev = "v${version}";
+    hash = "sha256-E7kVPJhEtVjth3pAWZtWg7iXxVmlGVoqTI06FhvlADE=";
   };
 
+  patches = [ ];
+
+  buildInputs = old.buildInputs or [ ] ++ [
+    libplist
+  ];
+
   nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [
     makeWrapper
   ];
