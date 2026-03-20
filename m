From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Fri, 20 Mar 2026 11:46:18 +0000
Message-ID: <460845.rc2965327637@nixpkgs.nixlore.dev>
In-Reply-To: <460845.rc2545754121@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev> <460845.rc2545754121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#discussion_r2965327637
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-microhs.nix b/pkgs/development/haskell-modules/configuration-microhs.nix
> @@ -0,0 +1,104 @@
> [...]
> +  template-haskell = null;
> +  terminfo = self.terminfo_0_4_1_7;
> +  time = self.time_1_15;
> +  transformers = self.transformers_0_6_2_0;
> +  unix = self.unix_2_8_7_0;
> +  xhtml = self.xhtml_3000_4_0_0;
> +}
> +// lib.optionalAttrs (lib.versionAtLeast super.ghc.version "0.14.17.0") {

Well, it's like `stdenv`. Arguably the cross compiled ghc does not fit in the package set since it would expose packages no package in the package set should ever link against.

ghc has to be special and weird because it is not cleanly separable at the moment into libraries and compiler.
