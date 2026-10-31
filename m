From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfram-engine: update to 15.0.0
Date: Sat, 31 Oct 2026 13:58:56 +0000
Message-ID: <579097.rc4431942911@nixpkgs.nixlore.dev>
In-Reply-To: <579097.patch.fca97ea8bd2d@nixpkgs.nixlore.dev>
References: <579097@nixpkgs.nixlore.dev> <579097.patch.fca97ea8bd2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579097#discussion_r4431942911
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wolfram-engine/l10ns.nix b/pkgs/by-name/wo/wolfram-engine/l10ns.nix
> @@ -10,69 +10,99 @@ let
> [...]
> +          hash,
>            installer,
>          }:
>          {
>            inherit version lang;
>            name = "wolfram-engine-${version}" + lib.optionalString (lang != "en") "-${lang}";
> -          src = requireFile {
> +          src = fetchurl {

The license doesn't allow to redistribute the Wolfram engine. I'm not sure if this change will store it on the binary cache. In that case, we'd be violating the license.
