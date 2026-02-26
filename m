From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Thu, 26 Feb 2026 10:37:53 +0000
Message-ID: <463029.rc2858253954@nixpkgs.nixlore.dev>
In-Reply-To: <463029.patch.385085d8f016@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.patch.385085d8f016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2858253954
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
> @@ -126,16 +126,12 @@ def cleanup_ssh() -> None:
> [...]
> -    sudo: bool = False,
> -    **kwargs: Unpack[RunKwargs],
> -) -> subprocess.CompletedProcess[str]:
> -    "Wrapper around `subprocess.run` that supports extra functionality."
> +    env: Mapping[str, EnvValue] | None,
> +    remote: Remote | None,
> +    sudo: bool,
> +) -> tuple[Args, dict[str, str] | None, str | None]:

This type is very difficult to read. Maybe switch to a `NamedTuple`:

```python
_BuildRunArgs = NamedTuple("BuildRunArgs", args=Args, popen_env=dict[str, str] | None, process_input=str | None)

# we can also use it as
parsed_run_args = _build_run_args(args, env, remote, sudo)
parsed_run_args.args
```
