From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: default temp directory to /tmp if too long
Date: Sun, 01 Mar 2026 14:24:52 +0000
Message-ID: <495501.rc2869132479@nixpkgs.nixlore.dev>
In-Reply-To: <495501.rc2868960721@nixpkgs.nixlore.dev>
References: <495501@nixpkgs.nixlore.dev> <495501.rc2868960721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495501#discussion_r2869132479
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

Eh, I forgot to include this part of the path `nixos-rebuild.47i6dz8c`. Which would lower it further to 30 bytes. We're getting close to just always using `/tmp`. Any thoughts?

EDIT: and yes I do also hate this hack. The alternative would be to change directory to the tempdir, and then it can be as long as we want it to be. Or to make an upstream patch to openssh, which seems more difficult.
