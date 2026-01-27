From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ad: 0.3.1 -> 0.4.0
Date: Tue, 27 Jan 2026 05:46:11 +0000
Message-ID: <484284.patch.d29ae1620557@nixpkgs.nixlore.dev>
In-Reply-To: <484284@nixpkgs.nixlore.dev>
References: <484284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484284/commits/d29ae1620557ba5bb56f22f1c5c1916feebddba3
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit bumps ad to 0.4.0. It also skips the `editor_scenarios`
integration tests as they require Unix socket access which is
unavailable in the sandbox.

Fixes #482856
---
 pkgs/by-name/ad/ad/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/ad/package.nix b/pkgs/by-name/ad/ad/package.nix
index be2c814d1683..515a5fbeed06 100644
--- a/pkgs/by-name/ad/ad/package.nix
+++ b/pkgs/by-name/ad/ad/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ad";
-  version = "0.3.1";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "sminez";
     repo = "ad";
     tag = finalAttrs.version;
-    sha256 = "0rd4krklpnvaimzblqx2ckab6lk4apkmvnqr618gnx8i5f4nyl6m";
+    hash = "sha256-t9zhNAmUkjjVabaBlP/dGMHY11lxC3qqg0N0HK4nz2I=";
   };
 
-  cargoHash = "sha256:12g3fcym8184py66fgwahpb9q05dm9r9rbhh4l50yd62gkmifc93";
+  cargoHash = "sha256-T1y7Xnyhet3a/Obb4RJ+iJE4wWpmQf0fnhxfTzM6dm0=";
 
   nativeBuildInputs = [ installShellFiles ];
 
@@ -25,6 +25,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # both assume `/usr/bin/sh` exists
     "--skip=buffer::tests::try_expand_known_works::file_that_exists_abs_path"
     "--skip=buffer::tests::try_expand_known_works::file_that_exists_abs_path_with_addr"
+    # integration tests require filesystem and Unix socket access
+    "--skip=editor_scenarios::"
   ];
 
   postInstall = ''
