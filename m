From: "badele" <badele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/facter: add debug reporting for generated config
Date: Fri, 12 Jun 2026 14:41:49 +0000
Message-ID: <530006.rc3404154588@nixpkgs.nixlore.dev>
In-Reply-To: <530006.rc3403184942@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev> <530006.rc3403184942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006#discussion_r3404154588
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/lib.nix b/nixos/modules/hardware/facter/lib.nix
> @@ -45,12 +45,27 @@ let
> [...]
> +    {
> +      moduleName,
> +      path,
> +      value,
> +      facterValue ? value,
> +    }:
> +    lib.mkMerge [
> +      (lib.setAttrByPath (lib.splitString "." path) value)

I updated `mkFacterAssignment` to support both dotted strings and explicit attr paths.

Dotted strings still work for the common ergonomic case, while list-based paths now handle attribute names containing literal "." segments correctly.
