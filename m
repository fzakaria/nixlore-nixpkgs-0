From: "Bert Proesmans" <bproesmans@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windmill: Only test package on x86_64-linux
Date: Tue, 02 Dec 2025 19:20:47 +0000
Message-ID: <467235.patch.3b91103cf1e5@nixpkgs.nixlore.dev>
In-Reply-To: <467235@nixpkgs.nixlore.dev>
References: <467235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467235/commits/3b91103cf1e57c63029d86d1c0894b46c6a8066a
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The offborg platform has an aarch64-linux machine without enough
performance causing unwanted failures. This change prevents offborg
from running the tests on that platform and wasting resources.
---
 pkgs/by-name/wi/windmill/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/windmill/package.nix b/pkgs/by-name/wi/windmill/package.nix
index e0d848dd9900..bc400394e1a0 100644
--- a/pkgs/by-name/wi/windmill/package.nix
+++ b/pkgs/by-name/wi/windmill/package.nix
@@ -244,7 +244,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./update-ui_builder.sh
   ];
 
-  passthru.tests = lib.optionalAttrs (stdenv.hostPlatform.isLinux) nixosTests.windmill;
+  passthru.tests = lib.optionalAttrs (
+    # Only ofborg platform x86_64-linux has enough performance for stable/valid test results.
+    stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64
+  ) nixosTests.windmill;
 
   meta = {
     changelog = "https://github.com/windmill-labs/windmill/blob/${src.rev}/CHANGELOG.md";
