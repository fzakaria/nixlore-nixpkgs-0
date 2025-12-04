From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v4l2loopback: Add update script and update to latest version (0.15.3). Fixes Linux 6.18 build.
Date: Thu, 04 Dec 2025 03:38:20 +0000
Message-ID: <467572.rc2587351309@nixpkgs.nixlore.dev>
In-Reply-To: <467572.rc2587222590@nixpkgs.nixlore.dev>
References: <467572@nixpkgs.nixlore.dev> <467572.rc2587222590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467572#discussion_r2587351309
X-GitHub-Login: Dietr1ch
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

Moved, and switched to `nix-update-script`. I recreated the same update commit with it.

I guess it's convenient to have a one-liner. It requires extra 50MB disk + 10MB download, but probably people working with nixpkgs have that around already.
