From: "kenchan" <kenchan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump mise to 2026.12.2
Date: Fri, 04 Dec 2026 02:16:56 +0000
Message-ID: <597104.c7398772128@nixpkgs.nixlore.dev>
In-Reply-To: <597104@nixpkgs.nixlore.dev>
References: <597104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597104#issuecomment-7398772128
X-GitHub-Login: kenchan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting the same attestation issue (jdx/mise#16409), thanks for picking this up.

I built this on aarch64-darwin and on aarch64-linux (nixos/nix in Docker, sandbox enabled). Darwin passes, but on Linux the check phase fails 10 tests, and `passthru.tests.usageCompat` fails on both:

- `plugins::system_plugins::tests::*` (7) and `typed_consent::tests::ownership_checks_*` (2): they require every path component up to `/` to be owned by root or the current user, which the sandbox does not provide
- `sandbox::landlock::tests::test_network_only_sandbox_keeps_reparenting_an_outer_sandbox_allows`
- `usageCompat`: completers in the new spec use `words[CURRENT]`, so `usage complete-word` without words fails with `shell_quote expects a string`

Suggested change (I haven't re-run Linux with these skips yet):
```diff
diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 93d6e7b..286e291 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -207,6 +207,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # chmods setuid, which the sandbox refuses
     "--skip"
     "system_install::tests::archive_boundary"
+    # ownership checks want every path component up to / owned by root or the
+    # build user, which the sandbox's user namespace does not show
+    "--skip"
+    "plugins::system_plugins::tests::"
+    "--skip"
+    "config::config_file::typed_consent::tests::ownership_checks_each_link_on_the_way"
+    "--skip"
+    "config::config_file::typed_consent::tests::ownership_checks_the_directories_a_link_leads_through"
+    "--skip"
+    "sandbox::landlock::tests::test_network_only_sandbox_keeps_reparenting_an_outer_sandbox_allows"
   ];
 
   # every test process resets the same fixed $HOME/cwd
@@ -261,7 +271,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
             for shl in bash fish zsh; do
               echo "testing $shl"
-              usage complete-word --shell $shl --file <(mise usage)
+              usage complete-word --shell $shl --file <(mise usage) -- mise ""
             done
 
             touch $out
```
