From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stylance-cli: 0.7.1 -> 0.7.4, add version test
Date: Wed, 26 Nov 2025 10:57:17 +0000
Message-ID: <464612.rc2564524671@nixpkgs.nixlore.dev>
In-Reply-To: <464612.rc2564327665@nixpkgs.nixlore.dev>
References: <464612@nixpkgs.nixlore.dev> <464612.rc2564327665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464612#discussion_r2564524671
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stylance-cli/package.nix b/pkgs/by-name/st/stylance-cli/package.nix
> @@ -2,17 +2,26 @@
>    lib,
>    rustPlatform,
>    fetchCrate,
> +  testers,
>  }:
> -rustPlatform.buildRustPackage rec {
> +let
>    pname = "stylance-cli";

Could you address this concern:
> Is there some consensus around this? Or do I just have to guess which approach to go with and hope it aligns with whoever is reviewing my PR?

This package didn't use `finalAttrs` before and the only reason I added it was for passing `finalAttrs.finalPackage` to `testers.testVersion`. To me it feels arbitrary and frustrating to be arguing over this when the issue (https://github.com/NixOS/nixpkgs/issues/310373) is still open and plenty of other packages (I think the majority), including new ones, don't use finalAttrs for this either.

Also, should `finalAttrs` be used for `meta.changelog` as well then? Does it make sense to update the changelog link to something that probably doesn't even exist, just because someone decided to override the version for their patched package? I think `finalAttrs` is a fantastic tool but I'm not sure it's applicable here.

If you feel strongly about this, I'll add `finalAttrs` back in. But I would appreciate if you could address my concerns first.
