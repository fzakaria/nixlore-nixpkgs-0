From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nono: 0.74.0 -> 0.79.0
Date: Tue, 06 Oct 2026 07:15:17 +0000
Message-ID: <564268.c6011338870@nixpkgs.nixlore.dev>
In-Reply-To: <564268@nixpkgs.nixlore.dev>
References: <564268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564268#issuecomment-6011338870
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fixed it on darwin

```diff
diff --git a/pkgs/by-name/no/nono/package.nix b/pkgs/by-name/no/nono/package.nix
index 05bbe8848146..7f8279ff7d92 100644
--- a/pkgs/by-name/no/nono/package.nix
+++ b/pkgs/by-name/no/nono/package.nix
@@ -214,6 +214,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       # doesn't work inside of the /nix dir, which build-dir is under
       "write_glob_grants_write_not_read"
 
+      # manifest_roundtrip
+      # doesn't work inside of the /nix dir, which build-dir is under
+      "manifest_custom_credential_does_not_unknown_service"
+
       # `git init` intermittently fails with ENOENT, most likely because a
       # concurrent test mutates PATH under the shared env lock
       "tool_sandbox::dynamic_providers::tests::git_read_main_worktree_returns_main_repo_root_in_linked_worktree"
```
