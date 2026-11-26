From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libc7zip: init at 1.10.0; butler: modernize, use `libc7zip`
Date: Thu, 26 Nov 2026 10:38:21 +0000
Message-ID: <593344.rc4707116190@nixpkgs.nixlore.dev>
In-Reply-To: <593344.patch.935c8bbc2cb3@nixpkgs.nixlore.dev>
References: <593344@nixpkgs.nixlore.dev> <593344.patch.935c8bbc2cb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593344#discussion_r4707116190
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/butler/package.nix b/pkgs/by-name/bu/butler/package.nix
> @@ -1,32 +1,110 @@
> [...]
> -    hash = "sha256-XODUoDjntEjc/sy92BirIDAJ4GmxzdDvD+laRDDd4CA=";
> +    hash = "sha256-RNjOph2sxqu49cyfXwX0VFgiAxtAivulSnKoax1BRKQ=";
> +    leaveDotGit = true;
> +
> +    postFetch = ''
> +      cd "$out"
> +      git rev-parse HEAD > COMMIT
> +      git log -1 --pretty=%ct > SOURCE_DATE_EPOCH

Nit: While this can be verified to work, `-1` doesn't work like some other commands, which use `-1` to indicate outputting each "entry" on a separate line (`ls -1`, for example). In cases where there's even a small chance of confusion, I'd recommend using the long option, in this case


```suggestion
      git log --max-count=1 --pretty=%ct > SOURCE_DATE_EPOCH
```
