From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h2o: use cacert bundle instead of vendored CA bundle
Date: Fri, 06 Nov 2026 13:28:41 +0000
Message-ID: <577128.rc4492906200@nixpkgs.nixlore.dev>
In-Reply-To: <577128.rc4492671536@nixpkgs.nixlore.dev>
References: <577128@nixpkgs.nixlore.dev> <577128.rc4492671536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577128#discussion_r4492906200
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
> @@ -86,6 +88,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      wrapProgram "$out/bin/h2olog" \
>          --set "PERL5LIB" "$PERL5LIB"
> +  ''
> +  + lib.optionalString (!withVendoredCACert) ''

https://github.com/NixOS/nixpkgs/pull/583917
