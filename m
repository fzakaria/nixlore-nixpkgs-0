From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oidc-agent: fix build by adding missing import
Date: Wed, 11 Nov 2026 18:40:31 +0000
Message-ID: <586688.rc4541881698@nixpkgs.nixlore.dev>
In-Reply-To: <586688.patch.1638b6013995@nixpkgs.nixlore.dev>
References: <586688@nixpkgs.nixlore.dev> <586688.patch.1638b6013995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586688#discussion_r4541881698
X-GitHub-Login: Scrumplex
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

This should be the merged commit patch.


```suggestion
      url = "https://github.com/indigo-dc/oidc-agent/commit/50c0c44815f0ca0076148de6f0034e4dc5ba4f5c.patch?full_index=1";
```
