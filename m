From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worktrunk: init at 0.29.0
Date: Wed, 11 Mar 2026 01:24:54 +0000
Message-ID: <496607.rc2915346132@nixpkgs.nixlore.dev>
In-Reply-To: <496607.rc2913783902@nixpkgs.nixlore.dev>
References: <496607@nixpkgs.nixlore.dev> <496607.rc2913783902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496607#discussion_r2915346132
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  checkFlags = [
> +    # Expects to run inside a git repository
> +    "--skip=git::recover::tests::test_current_or_recover_returns_repo_when_cwd_exists"
> +    # Insta snapshot mismatch across git versions
> +    "--skip=git::recover::tests::test_hint_for_repo_suggests_switch"
> +    # Expects `which` on PATH
> +    "--skip=output::commit_generation::tests::test_command_exists_known_command"

The test being disabled (from https://github.com/max-sixty/worktrunk/blob/24905111239ad5aeb8f871863ad8e9e1ebcf1342/src/output/commit_generation.rs#L229) is:

```rust
    #[test]
    fn test_command_exists_known_command() {
        // 'which' (Unix) or 'where' (Windows) should always exist
        #[cfg(not(windows))]
        assert!(command_exists("which"));
        #[cfg(windows)]
        assert!(command_exists("where"));
    }
```

And the `command_exists` function it calls (in https://github.com/max-sixty/worktrunk/blob/24905111239ad5aeb8f871863ad8e9e1ebcf1342/src/output/commit_generation.rs#L55) is:

```rust
/// Check if a command is available in PATH.
///
/// Uses platform-appropriate method: `where` on Windows, `which` on Unix.
fn command_exists(cmd: &str) -> bool {
    #[cfg(windows)]
    let check_cmd = "where";
    #[cfg(not(windows))]
    let check_cmd = "which";

    std::process::Command::new(check_cmd)
        .arg(cmd)
        .stdout(std::process::Stdio::null())
        .stderr(std::process::Stdio::null())
        .status()
        .map(|s| s.success())
        .unwrap_or(false)
}
```

so on linux it's calling `which which` ... which is not in the sandbox by default. I could add it to `nativeCheckInputs` but the test itself is a bit absurd so I'm choosing to skip.
