From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.36.04 -> 6.38.00
Date: Sun, 26 Oct 2025 17:25:18 +0000
Message-ID: <454678.rc2463931109@nixpkgs.nixlore.dev>
In-Reply-To: <454678.rc2463856841@nixpkgs.nixlore.dev>
References: <454678@nixpkgs.nixlore.dev> <454678.rc2463856841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454678#discussion_r2463931109
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -170,7 +152,7 @@ stdenv.mkDerivation rec {
>      "-Dfitsio=OFF"
>      "-Dmathmore=ON"
>      "-Dsqlite=OFF"
> -    "-Dtmva-pymva=OFF"
> +    "-Dthisroot_scripts=OFF"

The setup hook is not needed anymore. We have made many improvements to ROOT recently that made it work without setting any environment variables. The only variable that was still to be set for use in Python was the `PYTHONPATH`, but this is also not needed if you use the actual nixpkgs Python ROOT package introduced in #418688.

So I expect the only breakage will be for users that relied on sourcing `thisroot.sh` previously to make the ROOT Python module work. But there is a clearly better way now. Should we write this down somewhere?
