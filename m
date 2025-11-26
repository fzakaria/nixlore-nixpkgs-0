From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stylance-cli: 0.7.1 -> 0.7.4, add version test
Date: Wed, 26 Nov 2025 11:29:36 +0000
Message-ID: <464612.rc2564618739@nixpkgs.nixlore.dev>
In-Reply-To: <464612.rc2564327665@nixpkgs.nixlore.dev>
References: <464612@nixpkgs.nixlore.dev> <464612.rc2564327665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464612#discussion_r2564618739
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

> I need to clarify that the reason I want you to change to finalAttrs is because you are mixing let ... in and finalAttrs, which looks redundant.

Not anymore. After removing `testers.testVersion` `finalAttrs` wasn't being used anymore either. I'm open to change it back to using `finalAttrs` if you want, but right now it isn't redundant either way.

I think my main point though is that using both `let ... in` and `finalAttrs` is not redundant. They have different meanings, and for each use we should think about which one is more appropriate. I don't think we should prefer one for being easier to write, or looking better, or being less redundant, because they actually change how the package works.

That being said, the comment you linked does of course have a decent point about making it simpler to override src.

> I haven't seen such practice and I doubt if it is even worth discussing. Maybe you want to mention nix-env?

I also haven't had much need to override the version to something else. But if we write `changelog = ".../v${finalAttrs.version}/CHANGELOG.md"` then aren't we saying, whatever you override the version to be, we're gonna change the link to reflect that? Isn't that the whole point of `finalAttrs`? So I was thinking if it makes sense to update the link in such a way.
