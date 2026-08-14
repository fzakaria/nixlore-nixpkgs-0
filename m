From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolfetch: init at 0.5.4
Date: Fri, 14 Aug 2026 20:58:52 +0000
Message-ID: <552407.rc3787121908@nixpkgs.nixlore.dev>
In-Reply-To: <552407.patch.df35a2893733@nixpkgs.nixlore.dev>
References: <552407@nixpkgs.nixlore.dev> <552407.patch.df35a2893733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552407#discussion_r3787121908
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wolfetch/package.nix b/pkgs/by-name/wo/wolfetch/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-U6p2uyhqeKnCaXv3U8Z3riS6pBQGPuPrJ3e8adZr3Gk=";
> +  };
> +
> +  cargoLock.lockFile = ./Cargo.lock;
> +
> +  postInstall = ''
> +    ln -s $out/bin/wolfetch $out/bin/wfetch

```suggestion
    mv $out/bin/wfetch $out/bin/wolfetch
```
Since `wolfetch` is the main program here, is there a point in packaging a separate `wfetch` command that does the same thing?
