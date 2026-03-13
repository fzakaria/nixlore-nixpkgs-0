From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quaver: init at 1.7.2.0
Date: Fri, 13 Mar 2026 20:56:11 +0000
Message-ID: <497714.rc2933725198@nixpkgs.nixlore.dev>
In-Reply-To: <497714.rc2933706968@nixpkgs.nixlore.dev>
References: <497714@nixpkgs.nixlore.dev> <497714.rc2933706968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497714#discussion_r2933725198
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quaver/package.nix b/pkgs/by-name/qu/quaver/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +        Quaver.API Quaver.Dependencies Quaver.Resources Wobble
> +    '';
> +    hash = "sha256-vGPwck/QwcE3XMf+FTnHnz3dA0ZUEm5s6TqyckopSGI=";
> +  };
> +
> +  patches = [
> +    # Put data in a writable location (XDG_DATA_HOME or ~/.local/share) instead of the installation directory
> +    ./writable-path.patch

They won't accept because this is breaking change. I originally wanted to make it only write to `~/.local/share` if the installation dir is not writable so that this is not a breaking change, but the function is called very frequently during the game, and I am not aware of a way to reliably detect whether a dir is writable without impacting performance.
