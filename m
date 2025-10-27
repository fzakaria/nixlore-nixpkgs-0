From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] eid-mw: use `finalAttrs` pattern
Date: Mon, 27 Oct 2025 23:11:28 +0000
Message-ID: <456307.rc2467382084@nixpkgs.nixlore.dev>
In-Reply-To: <456307.patch.7358ea8e2549@nixpkgs.nixlore.dev>
References: <456307@nixpkgs.nixlore.dev> <456307.patch.7358ea8e2549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456307#discussion_r2467382084
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eid-mw/package.nix b/pkgs/by-name/ei/eid-mw/package.nix
> @@ -81,20 +84,21 @@ stdenv.mkDerivation rec {
>      ''
>        install -D ${eid-nssdb-in} $out/bin/eid-nssdb
>        substituteInPlace $out/bin/eid-nssdb \
> -        --replace "modutil" "${nssTools}/bin/modutil"
> +        --replace-fail "modutil" "${nssTools}/bin/modutil"

I guess we could also have
```suggestion
        --replace-fail "modutil" "${lib.getExe' nssTools "modutil"}"
```
