From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] libsoup_2_4: drop
Date: Mon, 08 Jun 2026 14:16:33 +0000
Message-ID: <529295.rc3373894427@nixpkgs.nixlore.dev>
In-Reply-To: <529295.rc3371447195@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev> <529295.rc3371447195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295#discussion_r3373894427
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3001,6 +3001,10 @@ with haskellLib;
>      revision = null;
>      editedCabalFile = null;
>    } (warnAfterVersion "0.3.0.0" super.botan-bindings);
> +
> +  # 2026-05-31: Require libsoup 2.4, which has been dropped from Nixpkgs.
> +  gi-soup2 = markBroken super.gi-soup2;
> +  spike = markBroken super.spike;

i wasn't sure how to do this correctly, thanks for the pointers! i've tried this, but the latter script seems to be pulling in a bunch of unrelated changes (`hw-{int,ip,streams}` and `ihp*` all get marked transitively broken). it does this even on https://github.com/NixOS/nixpkgs/commit/76930fdd91ca50164be2a9197b00dc0b21a02c06, which is the commit this pr is (currently) rooted on. however, this does not happen if i pass `--fast` to `regenerate-hackage-packages.sh`. should i be using the `--fast` flag, or doing this somehow else to avoid pulling in random changes?
