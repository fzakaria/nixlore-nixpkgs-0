From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atuin-desktop: init at 0.1.3
Date: Tue, 07 Oct 2025 13:32:38 +0000
Message-ID: <448901.rc2410656712@nixpkgs.nixlore.dev>
In-Reply-To: <448901.rc2405147207@nixpkgs.nixlore.dev>
References: <448901@nixpkgs.nixlore.dev> <448901.rc2405147207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448901#discussion_r2410656712
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin-desktop/package.nix b/pkgs/by-name/at/atuin-desktop/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  env = {
> +    # Used upstream: https://github.com/atuinsh/desktop/blob/2f9a90963c4a6299bf35d8a49b0a2ffb8a28ee32/.envrc.
> +    NODE_OPTIONS = "--max-old-space-size=5120";
> +  };
> +
> +  preBuild = ''
> +    npm rebuild ts-tiny-activerecord
> +  '';

> `passAsFile` is necessary, apparently.

This is very weird, the current implementation never references the passed file at all. When using `passAsFile`, the contents of the variable ends up in a file named something like `/tmp/<hash>` and the only way to find this file is by referencing `$variablePath` (which the current implementation does not do). I wonder what's up with that.

> And moving `tauriBuildFlags` into the `preBuild` does not work, no? That would mean *executing* the command `tauriBuildFlags`, which would give `tauriBuildFlags: command not found`. Or am I missing something?

Nono, it does work. I tested the patch before I wrote the comment. If you look closely at `preBuild` you'll see that we're not executing anything, just creating a bash array named `tauriBuildFlags` with the desired contents. By writing bash directly we can easily decide whether or not variables should be escaped (unlike the nix attribute where it gets escaped no matter what for some reason).
