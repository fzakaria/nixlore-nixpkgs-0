From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gost: skip e2e tests
Date: Mon, 31 Aug 2026 13:35:13 +0000
Message-ID: <558396.patch.5030f71b3c43@nixpkgs.nixlore.dev>
In-Reply-To: <558396@nixpkgs.nixlore.dev>
References: <558396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558396/commits/5030f71b3c432843aec9f1642a749bda3a5e5320
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 18b26170f4584d7a6d3ea9459ed26564b348c198)
---
 pkgs/by-name/go/gost/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/go/gost/package.nix b/pkgs/by-name/go/gost/package.nix
index b5b879c9e9e7..bdc03a19a4f6 100644
--- a/pkgs/by-name/go/gost/package.nix
+++ b/pkgs/by-name/go/gost/package.nix
@@ -31,6 +31,9 @@ buildGoModule (finalAttrs: {
   # i/o timeout
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  # Skip e2e tests that require a Docker daemon.
+  excludedPackages = [ "tests/e2e" ];
+
   doInstallCheck = true;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
