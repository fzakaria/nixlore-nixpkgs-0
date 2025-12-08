From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add packages for seadrive-fuse, seadrive-gui
Date: Mon, 08 Dec 2025 08:34:52 +0000
Message-ID: <468353.rc2597572059@nixpkgs.nixlore.dev>
In-Reply-To: <468353.patch.21d814af4f2d@nixpkgs.nixlore.dev>
References: <468353@nixpkgs.nixlore.dev> <468353.patch.21d814af4f2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468353#discussion_r2597572059
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seadrive-gui/package.nix b/pkgs/by-name/se/seadrive-gui/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "haiwen";
> +    repo = "seadrive-gui";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-TAmLHoJmFZyGa0wMBBPBWYOOdBCiMBdVfrIBTCZ8Sig=";
> +  };
> +
> +  # Use plain signature for target_link_libraries

This comment should be about what build problem this is fixing, not how. Something like "Fix build for CMake 4 and Qt 6.something+".

Ideally these should also be upstreamed. Looks like there's some modernization efforts, but it's unclear when this will be merged https://github.com/haiwen/seadrive-gui/pull/484
