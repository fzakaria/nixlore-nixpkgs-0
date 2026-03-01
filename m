From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: default temp directory to /tmp if too long
Date: Sun, 01 Mar 2026 12:38:09 +0000
Message-ID: <495501.rc2868961819@nixpkgs.nixlore.dev>
In-Reply-To: <495501.patch.512bb6651141@nixpkgs.nixlore.dev>
References: <495501@nixpkgs.nixlore.dev> <495501.patch.512bb6651141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495501#discussion_r2868961819
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
> @@ -2,5 +2,19 @@
> [...]
> +# This is also required for Linux, if the user tries to build
> +# from inside a shell using `--target-host`, which will cause
> +# ssh to fail with "ControlPath too long"
> +def make_tmpdir() -> TemporaryDirectory[str]:
> +    tmp = TemporaryDirectory(prefix="nixos-rebuild.")
> +    if len(tmp.name) >= 60:
> +        tmp.cleanup()
> +        return TemporaryDirectory(prefix="nixos-rebuild.", dir="/tmp")

If we ever enter this situation, we need to debug log.
