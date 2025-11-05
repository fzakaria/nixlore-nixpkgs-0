From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastddsgen: unpin gradle and openjdk
Date: Wed, 05 Nov 2025 07:19:24 +0000
Message-ID: <458546.rc2493285100@nixpkgs.nixlore.dev>
In-Reply-To: <458546.patch.ffc5fcf3369b@nixpkgs.nixlore.dev>
References: <458546@nixpkgs.nixlore.dev> <458546.patch.ffc5fcf3369b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458546#discussion_r2493285100
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastddsgen/package.nix b/pkgs/by-name/fa/fastddsgen/package.nix
> @@ -3,36 +3,59 @@
> [...]
>      fetchSubmodules = true;
>      hash = "sha256-weGS340MvPitWMgWx1cWTgYgGcQfJSTUus8EcBob7hY=";
>    };
>  
> +  patches = [
> +    # Note: PR is not yet merged
> +    (fetchpatch2 {
> +      url = "https://github.com/eProsima/IDL-Parser/pull/179.diff";

I'm not sure whether using "squashed PR diff" is good. When the PR is amended or rebased its hash will change and Nix builds will fail. Adding individual commits of the PR, like [this](https://github.com/eProsima/IDL-Parser/pull/179/commits/801ed2f671322c0134b8db180529c9a400d5ed2b.patch), might be better, because the hash of the commit patch never changes. 

In nixpkgs, there is a few places where `pull/xxx.{diff,patch}` is used.  Maybe it is acceptable because hydra will cache the patches and it will be possible to always retrieve the patch from the NixOS binary cache. However if the PR changes before hydra builds it, it will be a problem. I've not found any guideline on this, but I think that using individual commits will be better.
