From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Sat, 18 Apr 2026 09:49:08 +0000
Message-ID: <432957.rc3104959220@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc3004962302@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc3004962302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r3104959220
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
> @@ -121,6 +121,10 @@ lib.makeOverridable (
>            (lib.remove null)
>          ];
>        in
> +      assert
> +        args ? name
> +        || (args ? pname && args ? version)
> +        || throw "buildEnv: expects arguments 'pname' and 'version', or 'name'";

> For context, the assertion was originally added in 19f546749c67a741a9a5770ad93417a4d7116911

That was a workaround I suggested for that PR to throw a meaningful error message when name attributes are missing.
