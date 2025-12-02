From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: support bzip2, lz4 and zstd compression formats
Date: Tue, 02 Dec 2025 21:47:10 +0000
Message-ID: <466666.rc2582883709@nixpkgs.nixlore.dev>
In-Reply-To: <466666.rc2577394668@nixpkgs.nixlore.dev>
References: <466666@nixpkgs.nixlore.dev> <466666.rc2577394668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466666#discussion_r2582883709
X-GitHub-Login: adamcstephens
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

Using a linkfarm is more fragile though. If new binaries get added to the upstream packages, we won't know about them and they could go missing. I honestly have no problem with moving this to `path` but we also need to be able to maintain these. I would request that another less fragile method than manually listing all the binaries should be used.

In practice, overriding the qemu version in path will not be any easier with a linkfarm and will likely require an overlay to work properly.
