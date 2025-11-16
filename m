From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lowdown: unset doInstallCheck instead of emptying installCheckPhase
Date: Sun, 16 Nov 2025 10:55:55 +0000
Message-ID: <462187.patch.3bb7b6d06e1d@nixpkgs.nixlore.dev>
In-Reply-To: <462187@nixpkgs.nixlore.dev>
References: <462187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462187/commits/3bb7b6d06e1d0350b2681252ec9e5b32cdd9af04
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lowdown/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/lowdown/package.nix b/pkgs/by-name/lo/lowdown/package.nix
index 0ed05f596982..d9ba6692ae52 100644
--- a/pkgs/by-name/lo/lowdown/package.nix
+++ b/pkgs/by-name/lo/lowdown/package.nix
@@ -97,9 +97,8 @@ stdenv.mkDerivation rec {
       rm "$lib/lib/liblowdown.so"
     '';
 
-  doInstallCheck = true;
-
-  installCheckPhase = lib.optionalString (!stdenv.hostPlatform.isDarwin || !enableDarwinSandbox) ''
+  doInstallCheck = !stdenv.hostPlatform.isDarwin || !enableDarwinSandbox;
+  installCheckPhase = ''
     runHook preInstallCheck
 
     echo '# TEST' > test.md
