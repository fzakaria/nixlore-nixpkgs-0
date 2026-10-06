From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nono: 0.74.0 -> 0.79.0
Date: Tue, 06 Oct 2026 10:19:36 +0000
Message-ID: <564268.c6014183139@nixpkgs.nixlore.dev>
In-Reply-To: <564268@nixpkgs.nixlore.dev>
References: <564268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564268#issuecomment-6014183139
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails on `aarch64-darwin` because of a new test in `tool_sandbox_keychain`:

```
nono: Sandbox initialization failed: Refusing to grant '/nix' (source: group:system_read_macos) because it overlaps protected nono state root '/nix/var/nix/builds/nix-.../home/.nono'.

failures:
    mediated_keychain_filesystem_access_respects_outer_bypasses
```

On darwin, the build directory is under `/nix`, so this is the same "doesn't work inside of the /nix dir" problem behind the other tests already skipped on darwin. Skipping it fixes the build:

```diff
--- a/pkgs/by-name/no/nono/package.nix
+++ b/pkgs/by-name/no/nono/package.nix
@@ -221,6 +221,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "write_glob_grants_write_not_read"
       "manifest_custom_credential_does_not_unknown_service"
 
+      # tool_sandbox_keychain
+      # doesn't work inside of the /nix dir, which build-dir is under
+      "mediated_keychain_filesystem_access_respects_outer_bypasses"
+
       # `git init` intermittently fails with ENOENT, most likely because a
       # concurrent test mutates PATH under the shared env lock
       "tool_sandbox::dynamic_providers::tests::git_read_main_worktree_returns_main_repo_root_in_linked_worktree"
```

Tested on `aarch64-darwin` with `cargoTestFlags = [ "--no-fail-fast" ]` so no other failing test binaries are hidden behind this one. All tests pass and the build succeeds.
