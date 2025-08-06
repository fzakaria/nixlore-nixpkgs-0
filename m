From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] difftastic: use 16k page size for jemalloc pages
Date: Wed, 06 Aug 2025 16:51:43 +0000
Message-ID: <431493.patch.5cada6a2e7e6@nixpkgs.nixlore.dev>
In-Reply-To: <431493@nixpkgs.nixlore.dev>
References: <431493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431493/commits/5cada6a2e7e62668f524d951b55b0de43f458044
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the prebuilt aarch64-linux package to work correctly on
Fedora Asahi Remix (or Raspberry Pi 5, for that matter).

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/by-name/di/difftastic/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/difftastic/package.nix b/pkgs/by-name/di/difftastic/package.nix
index de2580e0975e..fadb994b97f1 100644
--- a/pkgs/by-name/di/difftastic/package.nix
+++ b/pkgs/by-name/di/difftastic/package.nix
@@ -20,7 +20,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-1u3oUbqhwHXD90ld70pjK2XPJe5hpUbJtU78QpIjAE8=";
 
-  env = lib.optionalAttrs stdenv.hostPlatform.isStatic { RUSTFLAGS = "-C relocation-model=static"; };
+  env =
+    lib.optionalAttrs stdenv.hostPlatform.isStatic { RUSTFLAGS = "-C relocation-model=static"; }
+    // {
+      JEMALLOC_SYS_WITH_LG_PAGE = 16;
+    };
 
   # skip flaky tests
   checkFlags = [ "--skip=options::tests::test_detect_display_width" ];
