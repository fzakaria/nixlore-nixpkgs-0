From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: default temp directory to /tmp if too long
Date: Sun, 01 Mar 2026 15:10:37 +0000
Message-ID: <495501.rc2869224138@nixpkgs.nixlore.dev>
In-Reply-To: <495501.rc2868960721@nixpkgs.nixlore.dev>
References: <495501@nixpkgs.nixlore.dev> <495501.rc2868960721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495501#discussion_r2869224138
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
> @@ -2,5 +2,19 @@
> [...]
> +# Very long tmp dirs lead to "too long for Unix domain socket"
> +# SSH ControlPath errors. Especially macOS sets long TMPDIR paths.
> +# This is also required for Linux, if the user tries to build
> +# from inside a shell using `--target-host`, which will cause
> +# ssh to fail with "ControlPath too long"
> +def make_tmpdir() -> TemporaryDirectory[str]:
> +    tmp = TemporaryDirectory(prefix="nixos-rebuild.")
> +    if len(tmp.name) >= 60:

I've set it to 30 bytes now in the latest commit + changed the commit message to reflect that. I've also added some examples, that should hopefully provide some reasoning, so someone in the future might figure out why this hack was introduced, and the reasoning behind it. :)
