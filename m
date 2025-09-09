From: "fkokosinski" <fkokosinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tibia-launcher: init at 15.11.34ee73
Date: Tue, 09 Sep 2025 19:52:03 +0000
Message-ID: <440972.rc2334620430@nixpkgs.nixlore.dev>
In-Reply-To: <440972.rc2333768112@nixpkgs.nixlore.dev>
References: <440972@nixpkgs.nixlore.dev> <440972.rc2333768112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440972#discussion_r2334620430
X-GitHub-Login: fkokosinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tibia-launcher/package.nix b/pkgs/by-name/ti/tibia-launcher/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +}:
> +
> +let
> +  pname = "tibia-launcher";
> +  version = "15.11.34ee73";
> +
> +  # TODO: find appropriate flags for curl to avoid getting 403'd
> +  src = requireFile {

Yeah... this will be a problematic bit.

Unfortunately, CipSoft is not providing a versioned URL for the launcher. I've tried running `strings` through the binary, and found some interesting endpoints on the Tibia site. None of them, however, provided a versioned URL for the launcher.

I've found an example of an unversioned URL e.g. here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/dd/ddm/package.nix#L22.

I understand that the current solution is less than ideal. My hope is that since I'm using this software frequently, I'd be able to keep up with any changes that might happen to that downloaded archive.

I'm of course open to exploring other ways of tackling this, but I'm running out of ideas, unfortunately.
