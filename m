From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] tests.dotnet.cross-target: include target sdk version in name
Date: Wed, 13 May 2026 12:01:58 +0000
Message-ID: <519768.patch.c04a460d199d@nixpkgs.nixlore.dev>
In-Reply-To: <519768@nixpkgs.nixlore.dev>
References: <519768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519768/commits/c04a460d199d98cea1ea84ae2d7564b0c658e82e
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/dotnet/cross-target/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/test/dotnet/cross-target/default.nix b/pkgs/test/dotnet/cross-target/default.nix
index 4ada55016d56..4aab8d73a244 100644
--- a/pkgs/test/dotnet/cross-target/default.nix
+++ b/pkgs/test/dotnet/cross-target/default.nix
@@ -18,7 +18,7 @@ let
     dotnet-sdk_target:
 
     stdenv.mkDerivation {
-      name = "dotnet-cross-target-${dotnet-sdk_target.version}-test";
+      name = "dotnet-cross-target-${dotnet-sdk_target.version}-from-${dotnet-sdk.version}-test";
 
       nativeBuildInputs = [
         (dotnetCorePackages.combinePackages [
