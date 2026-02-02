From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushell: skip failing test on darwin
Date: Mon, 02 Feb 2026 10:51:37 +0000
Message-ID: <486233.patch.6e76ab58ba9f@nixpkgs.nixlore.dev>
In-Reply-To: <486233@nixpkgs.nixlore.dev>
References: <486233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486233/commits/6e76ab58ba9f30f77f8276a7474cea9d2d8956fd
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix
index 4e5a2f2b24b9..348e7766b1e1 100644
--- a/pkgs/by-name/nu/nushell/package.nix
+++ b/pkgs/by-name/nu/nushell/package.nix
@@ -67,6 +67,9 @@ rustPlatform.buildRustPackage {
       # The skipped tests all fail in the sandbox because in the nushell test playground,
       # the tmp $HOME is not set, so nu falls back to looking up the passwd dir of the build
       # user (/var/empty). The assertions however do respect the set $HOME.
+      #
+      # On Darwin, path_is_a_list_in_repl fails with "Operation not permitted" in the sandbox:
+      # https://github.com/NixOS/nixpkgs/issues/485915
       set -x
       HOME=$(mktemp -d) cargo test -j $NIX_BUILD_CORES --offline -- \
         --test-threads=$NIX_BUILD_CORES \
@@ -77,7 +80,8 @@ rustPlatform.buildRustPackage {
                   --skip=plugins::config::some \
                   --skip=plugins::stress_internals::test_exit_early_local_socket \
                   --skip=plugins::stress_internals::test_failing_local_socket_fallback \
-                  --skip=plugins::stress_internals::test_local_socket
+                  --skip=plugins::stress_internals::test_local_socket \
+                  --skip=shell::environment::env::path_is_a_list_in_repl
         ''}
     )
     runHook postCheck
