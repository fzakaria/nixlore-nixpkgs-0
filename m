From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.9.8
Date: Mon, 10 Aug 2026 22:25:25 +0000
Message-ID: <550774.rc3753868476@nixpkgs.nixlore.dev>
In-Reply-To: <550774.patch.08b7947430ac@nixpkgs.nixlore.dev>
References: <550774@nixpkgs.nixlore.dev> <550774.patch.08b7947430ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550774#discussion_r3753868476
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prime-agent/package.nix b/pkgs/by-name/pr/prime-agent/package.nix
> @@ -0,0 +1,220 @@
> [...]
> +    done
> +    for path in docs examples skills; do
> +      cp -R "packages/coding-agent/$path" "$packageDir/packages/coding-agent/$path"
> +    done
> +
> +    # The kernel bootstrap runs uv python install 3.11 explicitly when no kernel
> +    # venv exists yet (bootstrap.ts), never blocks it and breaks first run.
> +    # manual allows explicit installs while preventing surprise auto-downloads.

For me, it does download:

```console
$ uv python list --managed-python --only-installed
cpython-3.11.15-macos-aarch64-none    /Users/maxime/.local/bin/python3.11 -> /Users/maxime/.local/share/uv/python/cpython-3.11-macos-aarch64-none/bin/python3.11
cpython-3.11.15-macos-aarch64-none    /Users/maxime/.local/share/uv/python/cpython-3.11-macos-aarch64-none/bin/python3.11
```

But it is true that it does not use it:

```console
$ ls -l ~/.prime/agent/kernel-venv/bin/python
lrwxr-xr-x  1 maxime  staff  74 Aug 10 19:20 /Users/maxime/.prime/agent/kernel-venv/bin/python -> /nix/store/266hir9772884z0a0lcijswblgpvqwja-python3-3.11.15/bin/python3.11
```

I wonder if it would preferable to delete that `uv python install` line?
