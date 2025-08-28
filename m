From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 95/99] cudaPackages.tests.redists-installed: make broken assertion more descriptive
Date: Thu, 28 Aug 2025 00:24:55 +0000
Message-ID: <437723.patch.29d82a12fb29@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/29d82a12fb29be775e1487f2008af5fac76c449d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../cuda-modules/packages/tests/redists-installed.nix         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/tests/redists-installed.nix b/pkgs/development/cuda-modules/packages/tests/redists-installed.nix
index 84c25c6b9f0e..6a0ee88ae883 100644
--- a/pkgs/development/cuda-modules/packages/tests/redists-installed.nix
+++ b/pkgs/development/cuda-modules/packages/tests/redists-installed.nix
@@ -40,7 +40,9 @@ linkedWithoutLicenses.overrideAttrs (
 
       brokenAssertions = prevAttrs.passthru.brokenAssertions or [ ] ++ [
         {
-          message = "No redists are available for the current platform (${backendStdenv.hostNixSystem}); ensure proper licenses are allowed";
+          message =
+            "No redists are available for the current NVIDIA system identifier (${backendStdenv.hostRedistSystem});"
+            + " ensure proper licenses are allowed and that the CUDA version in use supports the system";
           assertion = availableRedistsForPlatform != { };
         }
       ];
