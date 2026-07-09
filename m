From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluesky-pds: 0.4.5006 -> 0.4.5009; use pnpm 10
Date: Thu, 09 Jul 2026 13:15:45 +0000
Message-ID: <539873.rc3551859108@nixpkgs.nixlore.dev>
In-Reply-To: <539873.patch.b7b339a10ebc@nixpkgs.nixlore.dev>
References: <539873@nixpkgs.nixlore.dev> <539873.patch.b7b339a10ebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539873#discussion_r3551859108
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluesky-pds/package.nix b/pkgs/by-name/bl/bluesky-pds/package.nix
> @@ -15,29 +15,38 @@
> [...]
>    sourceRoot = "${finalAttrs.src.name}/service";
>  
> +  patchFlags = [ "-p2" ];
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/bluesky-social/pds/commit/f8de5f08900c42023b01a4d10995556f16d05145.patch";
> +      hash = "sha256-6h6bgdZSaed2EezODqxdsrNTUGVDafdYRvi2izhgAgI=";
> +    })

How about this?
```suggestion
    (fetchpatch2 {
      url = "https://github.com/bluesky-social/pds/commit/f8de5f08900c42023b01a4d10995556f16d05145.patch?full_index=1";
      hash = "sha256-E0mWvLWQ4lFjkFgqtmMIESpNH7PSAB/QpSqxIwsj6Q8=";
    })
```
