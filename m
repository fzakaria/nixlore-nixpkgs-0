From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] stdenv/darwin: remove workarounds and do cleanup
Date: Thu, 15 Jan 2026 00:42:41 +0000
Message-ID: <463900.rc2692551033@nixpkgs.nixlore.dev>
In-Reply-To: <463900.rc2692391829@nixpkgs.nixlore.dev>
References: <463900@nixpkgs.nixlore.dev> <463900.rc2692391829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463900#discussion_r2692551033
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -44,6 +45,15 @@ let
> [...]
> +  # Workaround for losing `override` after using `overrideScope`
> +  # https://github.com/NixOS/nixpkgs/issues/447012
> +  overrideLlvmPackagesScope =
> +    llvmPackages: f:
> +    llvmPackages.overrideScope f
> +    // {
> +      override = g: overrideLlvmPackagesScope (llvmPackages.override g) f;
> +    };

It seemed to work. I pushed an update using this method instead.
