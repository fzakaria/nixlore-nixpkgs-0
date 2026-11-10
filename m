From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] dotnetCorePackages.sigtool: 0.1.3 -> 0.2.3
Date: Tue, 10 Nov 2026 21:38:56 +0000
Message-ID: <586420.patch.d0d80ceb4226@nixpkgs.nixlore.dev>
In-Reply-To: <586420@nixpkgs.nixlore.dev>
References: <586420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586420/commits/d0d80ceb4226de6636a86d194866f20dc7c14628
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/sigtool.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/sigtool.nix b/pkgs/development/compilers/dotnet/sigtool.nix
index 6d45a76c1699..1a56082ff889 100644
--- a/pkgs/development/compilers/dotnet/sigtool.nix
+++ b/pkgs/development/compilers/dotnet/sigtool.nix
@@ -5,14 +5,16 @@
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
 
   nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [
