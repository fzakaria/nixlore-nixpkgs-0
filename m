From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modctl: init at 0.2.2
Date: Fri, 26 Jun 2026 08:59:48 +0000
Message-ID: <534946.rc3480291288@nixpkgs.nixlore.dev>
In-Reply-To: <534946.patch.c80d453e9ced@nixpkgs.nixlore.dev>
References: <534946@nixpkgs.nixlore.dev> <534946.patch.c80d453e9ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534946#discussion_r3480291288
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modctl/package.nix b/pkgs/by-name/mo/modctl/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "-X github.com/modelpack/modctl/pkg/version.GitVersion=v${version}"
> +  ];
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    $out/bin/modctl --help > /dev/null
> +    $out/bin/modctl version 2>&1 | grep -q "v${version}"

The tests fail here for me on `aarch64-darwin` because:
1. `modctl version` is a full-blown `cobra` command, and so, like all other commands, it creates a `~/.modctl` directory before running
2. Go's `User` struct from [`os/user`](https://pkg.go.dev/os/user#User) package doesn't respect setting `$HOME` and does system calls directly.

The simplest fix is to override the args to `modctl version` to use a real (temporary) directory:
```suggestion
    $out/bin/modctl version --log-dir="$TMPDIR" --storage-dir="$TMPDIR" 2>&1 | grep -q "v${version}"
```

Possible fix upstream: use `os.UserHomeDir()` which respects `$HOME`
