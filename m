From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update nixos/hardware.fw-fanctrl + package fw-fanctrl
Date: Tue, 09 Jun 2026 01:13:53 +0000
Message-ID: <526318.rc3377255300@nixpkgs.nixlore.dev>
In-Reply-To: <526318.patch.bd19c24461a5@nixpkgs.nixlore.dev>
References: <526318@nixpkgs.nixlore.dev> <526318.patch.bd19c24461a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526318#discussion_r3377255300
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -5,83 +5,115 @@
> [...]
> +      ''
> +    else
> +      userConfig;
>  in
>  {
> +  imports = [
> +    (lib.mkRenamedOptionModule
> +      [ "hardware" "fw-fanctrl" "ectoolPackage" ]

this is not really a renamed option. maybe mkRemovedOptionModule
