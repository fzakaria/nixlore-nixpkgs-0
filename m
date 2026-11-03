From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misskey: 2026.10.0 -> 2026.10.1
Date: Tue, 03 Nov 2026 16:41:38 +0000
Message-ID: <582697.rc4457680274@nixpkgs.nixlore.dev>
In-Reply-To: <582697.rc4457461922@nixpkgs.nixlore.dev>
References: <582697@nixpkgs.nixlore.dev> <582697.rc4457461922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582697#discussion_r4457680274
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
> @@ -44,6 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
>          "resolve('/run/misskey/default.json')"
>      substituteInPlace {.,packages/backend}/package.json \
>        --replace-fail "pnpm compile-config && " ""
> +    substituteInPlace pnpm-workspace.yaml \
> +      --replace-fail 'engineStrict: true' 'engineStrict: false'

The package wants a newer nodejs minor point version than nixpkgs has at the moment, and will not compile otherwise 
https://github.com/misskey-dev/misskey/blob/14554ff2b49d9b1a26d9a1444e783f08eaa29444/packages/backend/package.json#L7

Imo this is a less disruptive than patching package.json as thats likely gonna change more often.
