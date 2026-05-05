From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jitterentropy: 3.6.3 -> 3.7.0; jitterentropy-rngd: 1.2.8 -> 1.3.1
Date: Tue, 05 May 2026 12:34:44 +0000
Message-ID: <516780.rc3188420492@nixpkgs.nixlore.dev>
In-Reply-To: <516780.patch.6117ffd517d6@nixpkgs.nixlore.dev>
References: <516780@nixpkgs.nixlore.dev> <516780.patch.6117ffd517d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516780#discussion_r3188420492
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/jitterentropy-rngd.nix b/nixos/modules/services/security/jitterentropy-rngd.nix
> @@ -11,12 +11,53 @@ in
> [...]
>      package = lib.mkPackageOption pkgs "jitterentropy-rngd" { };
> +    osr = lib.mkOption {
> +      type = lib.types.ints.between 3 20;
> +      default = 3;
> +      description = "Oversampling rate for jitterentropy (3 to 20)";
> +    };
> +    flags = lib.mkOption {
> +      type = lib.types.int;

Is this being an integer correct? Why is the argument called flags?
