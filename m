From: "srghma" <srghma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] isabelle: rewrite to avoid binary tarballs
Date: Sat, 14 Nov 2026 03:41:14 +0000
Message-ID: <567461.rc4571280094@nixpkgs.nixlore.dev>
In-Reply-To: <567461.patch.b0a07464160b@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev> <567461.patch.b0a07464160b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461#discussion_r4571280094
X-GitHub-Login: srghma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelleComponents/binary/default.nix b/pkgs/by-name/is/isabelleComponents/binary/default.nix
> @@ -0,0 +1,331 @@
> [...]
> +      --replace-fail 'contrib/cvc5-1.2.0-1' '${isabelleComponents.cvc5.settings}' \
> +      --replace-fail 'contrib/e-3.2' '${isabelleComponents.e.settings}' \
> +      --replace-fail 'contrib/easychair-3.5' '${isabelleComponents.easychair.settings}' \
> +      --replace-fail 'contrib/elm-0.19.1' '${isabelleComponents.elm.settings}' \
> +      --replace-fail 'contrib/eptcs-1.7.0' '${isabelleComponents.eptcs.settings}' \
> +      --replace-fail 'contrib/find_facts_web-${isabelleComponents.find_facts_web.version}' '${isabelleComponents.find_facts_web.settings}' \
> +      --replace-fail 'contrib/flatlaf-${isabelleComponents.flatlaf.version}' '${isabelleComponents.flatlaf.settings}' \
> +      --replace-fail 'contrib/foiltex-${isabelleComponents.foiltex.version}' '${isabelleComponents.foiltex.settings}' \

Maybe better to pass settings as ordinary args into this file to allow overrides

In this case  `isabelleComponents_flatlaf_settings ? {...}`
