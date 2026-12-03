From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Thu, 03 Dec 2026 21:27:51 +0000
Message-ID: <591060.rc4791761864@nixpkgs.nixlore.dev>
In-Reply-To: <591060.rc4786276548@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev> <591060.rc4786276548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#discussion_r4791761864
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix b/pkgs/development/compilers/ghc/bootstrap/6.2.2/base.nix
> @@ -0,0 +1,148 @@
> [...]
> +        cd ghc/utils/hsc2hs
> +        mhs -XCPP -D__GLASGOW_HASKELL__=622 -i. -i${files}/hsc2hs/shims \
> +          -i${files}/shims-h98 Main -ohsc2hs.c
> +        cc -w -O1 -I${mhsRuntime} -I${mhsRuntime}/unix \
> +          ${mhsRuntime}/main.c ${mhsRuntime}/eval.c hsc2hs.c -lm -o hsc2hs
> +        install -D hsc2hs "$out/bin/hsc2hs"
> +        install -Dm644 template-hsc.h "$out/share/template-hsc.h"
> +      '';

Done, and every derivation in the chain sets `strictDeps` now.  I skipped `separateDebugInfo`, since unlit and hsc2hs only run inside the chain and nothing installs them.
