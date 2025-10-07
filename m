From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] agdaPackages.agda2hs-base: don't hard code agda2hs source name
Date: Tue, 07 Oct 2025 17:43:54 +0000
Message-ID: <449581.patch.3e1081d9624d@nixpkgs.nixlore.dev>
In-Reply-To: <449581@nixpkgs.nixlore.dev>
References: <449581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449581/commits/3e1081d9624d897bb75e8ea984d3ad5f0acf4c30
X-GitHub-Login: Sander-Mirck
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
 
