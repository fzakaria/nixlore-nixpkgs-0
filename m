From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl: fix reference to nginx-http3 in `passthru.tests`
Date: Wed, 28 Oct 2026 10:40:03 +0000
Message-ID: <579999.patch.f43f5c4a2480@nixpkgs.nixlore.dev>
In-Reply-To: <579999@nixpkgs.nixlore.dev>
References: <579999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579999/commits/f43f5c4a2480408228d0dd02cc755f5a33872ebc
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixup from https://github.com/NixOS/nixpkgs/pull/575962#issuecomment-6453856216
---
 pkgs/by-name/cu/curlMinimal/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index a81f5ecd2b4a..f30e69b78bbe 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -302,7 +302,7 @@ stdenv.mkDerivation (finalAttrs: {
         # error: attribute 'override' missing
         # Additional checking with support http3 protocol.
         # nginx-http3 = useThisCurl nixosTests.nginx-http3;
-        nginx-http3 = nixosTests.nginx-http3;
+        nginx-http3 = nixosTests.nginx.mainline.http3;
         pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
         static = pkgsStatic.curl;
       };
