From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stirling-pdf.services.default: init modular service
Date: Mon, 23 Mar 2026 07:34:07 +0000
Message-ID: <502210.rc2973341064@nixpkgs.nixlore.dev>
In-Reply-To: <502210.patch.5b65ec4c62d8@nixpkgs.nixlore.dev>
References: <502210@nixpkgs.nixlore.dev> <502210.patch.5b65ec4c62d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502210#discussion_r2973341064
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
> @@ -4,116 +4,51 @@
> [...]
>    cfg = config.services.stirling-pdf;
>  in
>  {
> +  imports =
> +    map
> +      (
> +        opt:
> +        lib.mkAliasOptionModule

idea copied from redlib modular service pr.

Can be changed to `mkRenamedOptionModule` once we are all happy with modular services becoming the default way to add new modules. (i.e once all missing features mentioned in the tracking issue are covered)
