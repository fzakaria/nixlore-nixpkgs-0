From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: add package override config
Date: Mon, 12 Oct 2026 16:16:58 +0000
Message-ID: <556141.rc4250146036@nixpkgs.nixlore.dev>
In-Reply-To: <556141.rc3865422077@nixpkgs.nixlore.dev>
References: <556141@nixpkgs.nixlore.dev> <556141.rc3865422077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556141#discussion_r4250146036
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -176,6 +176,44 @@ in
> [...]
>      };
>  
> +    package = mkOption {
> +      type = types.package;
> +      example = literalExpression ''
> +        let
> +          systemd = config.systemd.package;
> +          disabledAllWith = lib.pipe systemd.override [

That is a good point!

Using `pkgs.systemdMinimal` is a way better example, since it is shorter.
