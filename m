From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: 16.0.0 -> 16.1.0
Date: Tue, 15 Sep 2026 08:52:29 +0000
Message-ID: <563255.rc4013769498@nixpkgs.nixlore.dev>
In-Reply-To: <563255.patch.c78a4b54290f@nixpkgs.nixlore.dev>
References: <563255@nixpkgs.nixlore.dev> <563255.patch.c78a4b54290f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563255#discussion_r4013769498
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastly/package.nix b/pkgs/by-name/fa/fastly/package.nix
> @@ -1,68 +1,49 @@
> [...]
> -    # to retrieve the commit SHA, and remove the directory afterwards,
> -    # since it is not needed after that.
> -    leaveDotGit = true;
> -    postFetch = ''
> -      cd "$out"
> -      git rev-parse --short HEAD > $out/COMMIT
> -      find "$out" -name .git -print0 | xargs -0 rm -rf
> -    '';

This loses the commit information:

```
❯ results/fastly-x86_64-linux/bin/fastly version
Fastly CLI version v16.1.0 (unknown)
Built with go version go1.26.7 linux/amd64 (2026-09-15)
```
