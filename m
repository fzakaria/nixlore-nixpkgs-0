From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: default temp directory to /tmp if too long
Date: Sun, 01 Mar 2026 14:22:57 +0000
Message-ID: <495501.rc2869129628@nixpkgs.nixlore.dev>
In-Reply-To: <495501.rc2868960721@nixpkgs.nixlore.dev>
References: <495501@nixpkgs.nixlore.dev> <495501.rc2868960721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495501#discussion_r2869129628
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

It's copied from the old nixos-rebuild, it seems like a fairly sane default. If we just want to detect, that we are inside a shell, we could just do it as low as 41 (`/tmp/nix-shell-1kqklgwvzyb463sasqq66q1dg1`). If we take the absolute worst case I could think of FQDN that someone could encounter, then it should be ~52 (`108-len("ec2-123-123-123-123.ap-southeast-2.compute.amazonaws.com")`), which also seems okay to me. But yeah, it is a magic constant. 

Should be fixed in latest commit :)
