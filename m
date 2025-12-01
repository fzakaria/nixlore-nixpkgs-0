From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/58] lowdown: unset doInstallCheck instead of emptying installCheckPhase
Date: Mon, 01 Dec 2025 12:08:54 +0000
Message-ID: <466791.patch.3bb7b6d06e1d@nixpkgs.nixlore.dev>
In-Reply-To: <466791@nixpkgs.nixlore.dev>
References: <466791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466791/commits/3bb7b6d06e1d0350b2681252ec9e5b32cdd9af04
X-GitHub-Login: K900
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
