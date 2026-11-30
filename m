From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsshd: 0.1.9 -> 0.1.11
Date: Mon, 30 Nov 2026 07:26:17 +0000
Message-ID: <594923.rc4736073652@nixpkgs.nixlore.dev>
In-Reply-To: <594923.patch.0e031df9c6ff@nixpkgs.nixlore.dev>
References: <594923@nixpkgs.nixlore.dev> <594923.patch.0e031df9c6ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594923#discussion_r4736073652
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsshd/package.nix b/pkgs/by-name/ts/tsshd/package.nix
> @@ -2,56 +2,47 @@
> [...]
>  
>    ldflags = [
>      "-s"
>      "-w"
>    ];
>  
> +  patches = lib.optionals (finalAttrs.version == "0.1.11") [
> +    ./session-tests-0.1.11.patch

Now that the fix is merged upstream, could we backport it with `fetchpatch` and remove the local patch file?
```suggestion
    (fetchpatch {
      url = "https://github.com/trzsz/tsshd/commit/f1c022780e481b809e46febf5249c9705133603b.patch";
      hash = "sha256-xBFhaMt5bfyNBIzPAmORigvjuiiXylhkh3Fes1r06Z0=";
    })
```
