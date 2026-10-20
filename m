From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu-primehack: 1.0.8 -> 1.0.9
Date: Tue, 20 Oct 2026 11:48:51 +0000
Message-ID: <576258.rc4324585189@nixpkgs.nixlore.dev>
In-Reply-To: <576258.patch.4c1e2ecab37d@nixpkgs.nixlore.dev>
References: <576258@nixpkgs.nixlore.dev> <576258.patch.4c1e2ecab37d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576258#discussion_r4324585189
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
> @@ -1,182 +1,78 @@
> [...]
> +      repo = "dolphin";
> +      tag = finalAttrs.version;
> +      hash = "sha256-SLTsDHDhBa1d5XOxQRNKBiBpIIntir9D4rhQtQz4w44=";
> +      fetchSubmodules = true;
> +      leaveDotGit = true;
> +      postFetch = ''
> +        pushd $out
> +        git rev-parse HEAD 2>/dev/null >$out/COMMIT

Stderr shouldn't receive anything if the command is successful, so we can probably do


```suggestion
        git rev-parse HEAD >$out/COMMIT
```
