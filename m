From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nushell: skip failing test on darwin
Date: Mon, 02 Feb 2026 14:44:02 +0000
Message-ID: <486297.patch.d56f3107ea6e@nixpkgs.nixlore.dev>
In-Reply-To: <486297@nixpkgs.nixlore.dev>
References: <486297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486297/commits/d56f3107ea6ef4ab36d8440b18cf32aa8c16f84a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix
index 43a1b5477937..044715171857 100644
--- a/pkgs/by-name/nu/nushell/package.nix
+++ b/pkgs/by-name/nu/nushell/package.nix
@@ -74,6 +74,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "plugins::stress_internals::test_exit_early_local_socket"
         "plugins::stress_internals::test_failing_local_socket_fallback"
         "plugins::stress_internals::test_local_socket"
+
+        # Error:   × I/O error: Operation not permitted (os error 1)
+        "shell::environment::env::path_is_a_list_in_repl"
       ];
 
       skippedTestsStr = lib.concatStringsSep " " (lib.map (testId: "--skip=${testId}") skippedTests);
