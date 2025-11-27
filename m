From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-menu: migrate to by-name
Date: Thu, 27 Nov 2025 11:48:02 +0000
Message-ID: <460376.rc2568274426@nixpkgs.nixlore.dev>
In-Reply-To: <460376.patch.0ed1e1f39214@nixpkgs.nixlore.dev>
References: <460376@nixpkgs.nixlore.dev> <460376.patch.0ed1e1f39214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460376#discussion_r2568274426
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-menu/package.nix b/pkgs/by-name/bi/bitwarden-menu/package.nix
> @@ -1,28 +1,34 @@
> [...]
>  
> -  propagatedBuildInputs = with python3Packages; [
> -    pynput
> -    xdg-base-dirs
> +  dependencies = [
> +    python3Packages.pynput
> +    python3Packages.xdg-base-dirs
> +    dmenu

A few points:

I'm not super in tune with the Python packaging idioms, but to me `dependencies` should only be used for Python packages, and `dmenu` should be in the _actual_ `propagatedBuildInputs`. Please chime in if someone more knowledgeable sees this.

Secondly, this is probably more aptly done by appending `dmenu` to PATH in the wrapper, rather than propagating the package. Then `nix run` will work correctly.

Thirdly, I am ambivalent about providing `dmenu` as a fallback, or just relying on the user to have `rofi`/`dmenu` installed _as well_. It _does_ make e.g: `nix run` work even if it _isn't_ installed.
