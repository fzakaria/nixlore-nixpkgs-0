From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: add cygwin system builder
Date: Sat, 03 Jan 2026 14:12:56 +0000
Message-ID: <476593.rc2658943575@nixpkgs.nixlore.dev>
In-Reply-To: <476593.patch.0bdefdd1ee44@nixpkgs.nixlore.dev>
References: <476593@nixpkgs.nixlore.dev> <476593.patch.0bdefdd1ee44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476593#discussion_r2658943575
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/cygwin/tarball.nix b/nixos/maintainers/scripts/cygwin/tarball.nix
> @@ -0,0 +1,184 @@
> [...]
> +        cp "${activate}" "$out"/activate
> +        substituteInPlace $out/activate --subst-var-by out "$out"
> +        ln -sr "${config.system.build.etc}"/etc $out/etc
> +      '';
> +
> +      tarball =
> +        let
> +          install = writeText "install.ps1" (

I should probably move these larger scripts to their own files
