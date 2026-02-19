From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimble: 0.20.1 -> 0.22.0
Date: Thu, 19 Feb 2026 04:07:42 +0000
Message-ID: <491665.c3924577496@nixpkgs.nixlore.dev>
In-Reply-To: <491665@nixpkgs.nixlore.dev>
References: <491665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491665#issuecomment-3924577496
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Breaking change will be incoming. So I will block this until then.
> 
> I'm not clear what breaking change effects this derivation, the other PR regarding nim versions should have no effect.
> 
> > This is a massive bugfix release and there's no reason to block it over unrelated changes.

Yes, but I was like there is a reason to block that you mentioned:
> 
> Welp there was a reason to block it, it's system nim resolution is broken. Meaning it will be impossible to use in conjunction with the nim distributed by nixos. (I was in the middle of preparing an issue for the `nimble` repo and was going to follow up here that we should wait till the next patch release since there are additional issues with it currently being fixed).
> 
> At the very least It needed this patch to work:
> 
> ```diff
> diff --git a/src/nimblepkg/vnext.nim b/src/nimblepkg/vnext.nim
> index 70ebdbf571..37e422c4ac 100644
> --- a/src/nimblepkg/vnext.nim
> +++ b/src/nimblepkg/vnext.nim
> @@ -150,7 +150,12 @@
>                  effectivePnim = resolvedPath
>            except CatchableError:
>              discard # Fall back to original pnim
> -    let dir = effectivePnim.parentDir.parentDir
> +    var dir = effectivePnim.parentDir.parentDir
> +    if not fileExists(dir / "nim.nimble"):
> +      # fallback for distribution-specific non-standard nim layout
> +      let (output, exitCode) = doCmdEx("nim --hints:off --eval:\"import std/compilesettings;echo querySetting(libPath)\"")
> +      if exitCode == 0:
> +        dir = output.parentDir
>      try:
>        return some getPkgInfoFromDirWithDeclarativeParser(dir, options, nimBin = "") #Can be empty as the code path for nim doesnt need it. 
>      except CatchableError:
> ```
