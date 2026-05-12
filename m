From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Tue, 12 May 2026 13:17:40 +0000
Message-ID: <515614.rc3226679300@nixpkgs.nixlore.dev>
In-Reply-To: <515614.rc3226612034@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev> <515614.rc3226612034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#discussion_r3226679300
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfyaml/package.nix b/pkgs/by-name/li/libfyaml/package.nix
> @@ -25,10 +25,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/pantoniou/libfyaml/commit/24b18e7363b336962fe160c1dc05ca57ba95783c.diff";
> +      hash = "sha256-yUoYZi4hLmaqndvnCOq1Bq/QXoX24DOZZD4+TEud55o=";
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/pantoniou/libfyaml/commit/9f2492ca27bb1fda64f2b12edc2da17406208b93.diff";
> +      hash = "sha256-MMiyebZsV9xI/5cQXA9F09dDNjwhkBX2+/1J1S8CR0o=";
> +    })

Exactly - fixed-output derivations (which includes the output of _any_ fetcher) will only be addressed by the hash and not the url - so the hash must always be reset to `""` if any changes were made to the url.
