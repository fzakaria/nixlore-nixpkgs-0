From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gxmatcheq-lv2: mark as linux-only
Date: Wed, 12 Nov 2025 20:20:43 +0000
Message-ID: <460919.rc2519698556@nixpkgs.nixlore.dev>
In-Reply-To: <460919.rc2518385256@nixpkgs.nixlore.dev>
References: <460919@nixpkgs.nixlore.dev> <460919.rc2518385256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460919#discussion_r2519698556
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gx/gxmatcheq-lv2/package.nix b/pkgs/by-name/gx/gxmatcheq-lv2/package.nix
> @@ -43,5 +43,6 @@ buildStdenv.mkDerivation (finalAttrs: {
>      description = "Matching Equalizer to apply EQ curve from one source to another source";
>      maintainers = with lib.maintainers; [ magnetophon ];
>      license = lib.licenses.gpl3;
> +    broken = stdenv.hostPlatform.isDarwin;

> > The errors look like upstream is making lots of hidden assumptions about the build platfrom.
> 
> Could you spell it out for me? Which assumptions is it making? How can you tell?

Maybe there is really only one example, but a very good one:

```
cat: /proc/cpuinfo: No such file or directory
```

`/proc/cpuinfo` is very Linux specific.
