From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agdaPackages.agda2hs-base: don't hard code agda2hs source name
Date: Mon, 06 Oct 2025 13:03:26 +0000
Message-ID: <449131.patch.2053ef9822ad@nixpkgs.nixlore.dev>
In-Reply-To: <449131@nixpkgs.nixlore.dev>
References: <449131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449131/commits/2053ef9822ad4bd4ebb1879ae72bc25943fb5b8e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchFromGitHub always results in "source" as sourceRoot, but this is
not true when e.g. using the Hackage tarball.
---
 pkgs/development/libraries/agda/agda2hs-base/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/agda/agda2hs-base/default.nix b/pkgs/development/libraries/agda/agda2hs-base/default.nix
index 97a3b6de4809..eb034878a51d 100644
--- a/pkgs/development/libraries/agda/agda2hs-base/default.nix
+++ b/pkgs/development/libraries/agda/agda2hs-base/default.nix
@@ -9,7 +9,9 @@ mkDerivation {
 
   inherit (haskellPackages.agda2hs) src version;
 
-  sourceRoot = "source/lib/base";
+  postUnpack = ''
+    sourceRoot="$sourceRoot/lib/base"
+  '';
 
   libraryFile = "base.agda-lib";
 
