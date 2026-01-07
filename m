From: "yuri-becker" <yuri-becker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: Package for Darwin
Date: Wed, 07 Jan 2026 12:42:08 +0000
Message-ID: <476601.rc2668283128@nixpkgs.nixlore.dev>
In-Reply-To: <476601.rc2664954336@nixpkgs.nixlore.dev>
References: <476601@nixpkgs.nixlore.dev> <476601.rc2664954336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476601#discussion_r2668283128
X-GitHub-Login: yuri-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
> @@ -1,74 +1,18 @@
> [...]
> -      '';
> -    });
> -
> -    # needed for nix-update
> -    inherit src;
> -  };
> +callPackage (if isDarwin then ./darwin.nix else ./linux.nix) {
> +  inherit src version;

Does ryan simply check if package.nix was changed, or does it evaluate package.nix? If the latter, it should work with inherting version.
Again, i copied this approach from fastmail-desktop, and it seems to work there: https://nixpkgs-update-logs.nix-community.org/fastmail-desktop/2026-01-07.log
I could, of course, also just put the version in package.nix, but I cannot tell if the version numbers will always be consistent across systems. But if that is necessary, I would just use the version from the latest linux_x86 binary and hope it'll work out.
