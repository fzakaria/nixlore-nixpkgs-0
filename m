From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/facter: add debug reporting for generated config
Date: Fri, 12 Jun 2026 12:02:14 +0000
Message-ID: <530006.rc3403184942@nixpkgs.nixlore.dev>
In-Reply-To: <530006.patch.adda96b74915@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev> <530006.patch.adda96b74915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006#discussion_r3403184942
X-GitHub-Login: hsjobeki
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

This breaks for paths that contain "." literals
Limitation might be fine, given that most paths don't contain "." literals, considering the ergonomics.

This limitation should be either clearly documented or resolved
