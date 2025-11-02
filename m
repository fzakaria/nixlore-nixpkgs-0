From: "David Soria Parra" <dsp@experimentalworks.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] atuin: skip test_var_generation_with_spaces test
Date: Sun, 02 Nov 2025 06:50:19 +0000
Message-ID: <457720.patch.4933350d6577@nixpkgs.nixlore.dev>
In-Reply-To: <457720@nixpkgs.nixlore.dev>
References: <457720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457720/commits/4933350d6577d73019ab0b202f0c6cf64a2b21de
X-GitHub-Login: dsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test fails in the Nix sandbox with a permission error.
---
 pkgs/by-name/at/atuin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index 5b7baf810135..f2952ec255df 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -62,6 +62,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=change_password"
     "--skip=multi_user_test"
     "--skip=store::var::tests::build_vars"
+    "--skip=store::var::tests::test_var_generation_with_spaces"
     # Tries to touch files
     "--skip=build_aliases"
   ];
