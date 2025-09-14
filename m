From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Sun, 14 Sep 2025 07:58:09 +0000
Message-ID: <440052.rc2347178110@nixpkgs.nixlore.dev>
In-Reply-To: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2347178110
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concourse/package.nix b/pkgs/by-name/co/concourse/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +    maintainers = with maintainers; [
> +      lenianiva
> +      lightquantum
> +    ];
> +  };
> +  inherit version src;
> +
> +  webui = stdenv.mkDerivation (finalAttrs: {

generally you should have one package definition per file, and callPackage to pull them in under passthru

see example https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/va/vaultwarden/package.nix (webvault for vaultwarden)
