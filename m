From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gxmatcheq-lv2: mark as linux-only
Date: Wed, 12 Nov 2025 14:31:51 +0000
Message-ID: <460919.rc2518549150@nixpkgs.nixlore.dev>
In-Reply-To: <460919.rc2518385256@nixpkgs.nixlore.dev>
References: <460919@nixpkgs.nixlore.dev> <460919.rc2518385256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460919#discussion_r2518549150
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

> I'm not sure what the comment should be.

See examples with: `git grep -B3 'broken = stdenv.hostPlatform.isDarwin'`.

> I could link to the failed build logs, would that help?
> Upstream doesn't mention platforms, but this used to build on darwin.

Yes, but a better comment would be a link to an upstream issue, since this used to build on Darwin.

> What do you mean by this?

The errors look like upstream is making lots of hidden assumptions about the build platfrom.

> There are no errors on aarch64_linux.

Great :).
