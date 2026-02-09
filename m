From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verifast: add Darwin support
Date: Mon, 09 Feb 2026 14:30:02 +0000
Message-ID: <429378.rc2782962032@nixpkgs.nixlore.dev>
In-Reply-To: <429378.rc2778731107@nixpkgs.nixlore.dev>
References: <429378@nixpkgs.nixlore.dev> <429378.rc2778731107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429378#discussion_r2782962032
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verifast/package.nix b/pkgs/by-name/ve/verifast/package.nix
> @@ -42,25 +44,62 @@ let
> [...]
> +    aarch64-darwin = fetchurl {
> +      url = "https://github.com/verifast/verifast/releases/download/${version}/${pname}-${version}-macos-aarch.tar.gz";
> +      hash = "sha256-/UicTlA4lFRk3OBgcsiS8YtDGmb7R7d6zeVLZo49HV8=";
> +    };
> +    x86_64-darwin = fetchurl {
> +      url = "https://github.com/verifast/verifast/releases/download/${version}/${pname}-${version}-macos.tar.gz";
> +      hash = "sha256-EVYPcnPsERfs2bqVQMbdR6TAv/ChQDrmCZNRl2Qs1Qw=";
> +    };

> Worth updating to use `fetchFromGitHub` while we're in here?

I don't know how that would work. Note we're fetching release tarballs, and not a particular git revision.
