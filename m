From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libc7zip: init at 1.10.0; butler: modernize, use `libc7zip`
Date: Thu, 26 Nov 2026 10:33:45 +0000
Message-ID: <593344.rc4707055763@nixpkgs.nixlore.dev>
In-Reply-To: <593344.patch.935c8bbc2cb3@nixpkgs.nixlore.dev>
References: <593344@nixpkgs.nixlore.dev> <593344.patch.935c8bbc2cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593344#discussion_r4707055763
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/butler/package.nix b/pkgs/by-name/bu/butler/package.nix
> @@ -1,32 +1,110 @@
> [...]
> +    hash = "sha256-RNjOph2sxqu49cyfXwX0VFgiAxtAivulSnKoax1BRKQ=";
> +    leaveDotGit = true;
> +
> +    postFetch = ''
> +      cd "$out"
> +      git rev-parse HEAD > COMMIT
> +      git log -1 --pretty=%ct > SOURCE_DATE_EPOCH
> +      find "$out" -name .git -print0 | xargs -0 rm -rf

Based on

```console
❯ git clone git@github.com:itchio/butler.git
❯ cd butler
❯ git checkout v15.32.0
❯ find -name .git
./.git
```

we should be able to simplify this to


```suggestion
      rm -rf .git
```
