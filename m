From: "djds" <djds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: support bzip2, lz4 and zstd compression formats
Date: Mon, 01 Dec 2025 19:15:00 +0000
Message-ID: <466666.rc2578312389@nixpkgs.nixlore.dev>
In-Reply-To: <466666.rc2577394668@nixpkgs.nixlore.dev>
References: <466666@nixpkgs.nixlore.dev> <466666.rc2577394668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466666#discussion_r2578312389
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -11,78 +11,78 @@ let
> [...]
> -      ++ lib.optionals config.security.apparmor.enable [
> -        apparmor-bin-utils
> +  path =
> +    with pkgs;
> +    [
> +      "/run/wrappers/bin"
> +      "${qemu_kvm}/libexec"
> +      cfg.package

~I don't understand this comment. I removed `makeBinPath`.~ Ah I see what you mean now.
