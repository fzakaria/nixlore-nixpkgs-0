From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensearch-dashboards: passthru nixos test
Date: Sat, 10 Oct 2026 20:40:41 +0000
Message-ID: <572592.patch.b6425e682018@nixpkgs.nixlore.dev>
In-Reply-To: <572592@nixpkgs.nixlore.dev>
References: <572592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572592/commits/b6425e6820184670332cbe17047b1dab643adfc9
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensearch-dashboards/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/opensearch-dashboards/package.nix b/pkgs/by-name/op/opensearch-dashboards/package.nix
index 9b2ad191cffd..edb1a667e152 100644
--- a/pkgs/by-name/op/opensearch-dashboards/package.nix
+++ b/pkgs/by-name/op/opensearch-dashboards/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  nixosTests,
 
   # nativeBuildInputs
   makeWrapper,
@@ -76,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
         update-source-version "opensearch-dashboards" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
       done
     '';
+    tests.nixos = nixosTests.opensearch-dashboards;
   };
 
   __structuredAttrs = true;
