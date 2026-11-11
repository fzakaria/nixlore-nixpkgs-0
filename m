From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oidc-agent: fix build by adding missing import
Date: Wed, 11 Nov 2026 20:42:01 +0000
Message-ID: <586688.rc4543021481@nixpkgs.nixlore.dev>
In-Reply-To: <586688.rc4541881698@nixpkgs.nixlore.dev>
References: <586688@nixpkgs.nixlore.dev> <586688.rc4541881698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586688#discussion_r4543021481
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oi/oidc-agent/package.nix b/pkgs/by-name/oi/oidc-agent/package.nix
> @@ -24,6 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-n88PQgFqsYiFwngaz1LGicVszoiepafshZa5/DiNw3I=";
>    };
>  
> +  patches = [
> +    # Proposed to upstream https://github.com/indigo-dc/oidc-agent/pull/671
> +    (fetchpatch {
> +      name = "crypt-stdio.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/indigo-dc/oidc-agent/pull/671.patch";

Thank you, is there another reason besides the fact that the commit is potentially more stable?
