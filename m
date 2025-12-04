From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v4l2loopback: Add update script and update to latest version (0.15.3). Fixes Linux 6.18 build.
Date: Thu, 04 Dec 2025 02:31:03 +0000
Message-ID: <467572.rc2587222590@nixpkgs.nixlore.dev>
In-Reply-To: <467572.patch.2320bd96f0d9@nixpkgs.nixlore.dev>
References: <467572@nixpkgs.nixlore.dev> <467572.patch.2320bd96f0d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467572#discussion_r2587222590
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/v4l2loopback/default.nix b/pkgs/os-specific/linux/v4l2loopback/default.nix
> @@ -5,21 +5,22 @@
> [...]
> +stdenv.mkDerivation rec {
>    pname = "v4l2loopback";
> -  version = "${version}-${kernel.version}";
> +  version = "0.15.3";
> +
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "v";
> +  };

Please put this above `meta`. Also `nix-update-script` would be better?
