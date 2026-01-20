From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Tue, 20 Jan 2026 23:03:32 +0000
Message-ID: <475728.rc2710375755@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2706467969@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2706467969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2710375755
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "kekeimiku";
> +      repo = "PointerSearcher-X";
> +      rev = "ba2b5eab4856aa4ffb3ece0bd2c7d0917fa4e6ce"; # last commit on pince_fix_32 branch
> +      hash = "sha256-skOM2dx+u7dYbWywaC8dtUuJuXzc4Mm6skBbMfaTwfY=";
> +    };
> +
> +    cargoLock.lockFile = ./libptrscan/Cargo.lock;

@SigmaSquadron it's a tricky one, like really. PINCE Is active and quickly overtaking legacy tools like scanmem/game conqueror. but the libs it uses is pretty ancient.

The packaging upstream is pretty funky as well as they only offically support AppImage, but Nix ofc doesn't support app images in a nice way. If you look through the resolved threads, I've tried to acoomadate for this with the help of everyone here.

I'm happy to tweak this, but this is not a simple solution.
