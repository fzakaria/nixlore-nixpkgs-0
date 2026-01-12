From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.fish: default useBabelfish to true
Date: Mon, 12 Jan 2026 07:52:27 +0000
Message-ID: <477302.rc2681178771@nixpkgs.nixlore.dev>
In-Reply-To: <477302.patch.abc4ee8b3055@nixpkgs.nixlore.dev>
References: <477302@nixpkgs.nixlore.dev> <477302.patch.abc4ee8b3055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477302#discussion_r2681178771
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fish.nix b/nixos/tests/fish.nix
> @@ -30,5 +45,9 @@
>        )
>        machine.wait_for_file("/etc/fish/config.fish")
>        config = machine.succeed("fish_indent -c /etc/fish/config.fish")
> +
> +      # Test babelfish with git prompt (the fix for "Unknown command: babelfish")
> +      babelfish.wait_for_file("/etc/fish/config.fish")
> +      babelfish.succeed("fish -ic 'echo babelfish test passed'")

This will never fail by the by, as `echo babelfish test passed` returns true.

```
> fish -c 'doesnotexist; echo hello' 2>/dev/null && echo world
hello
world
```
