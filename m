From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Catask: init at 2.7.0 and module
Date: Thu, 26 Mar 2026 20:47:22 +0000
Message-ID: <483167.rc2997588152@nixpkgs.nixlore.dev>
In-Reply-To: <483167.patch.ee3f8f270b1a@nixpkgs.nixlore.dev>
References: <483167@nixpkgs.nixlore.dev> <483167.patch.ee3f8f270b1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483167#discussion_r2997588152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catask/package.nix b/pkgs/by-name/ca/catask/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    cp -R * -t $out/share/catask
> +  '';
> +
> +  # Semi-opinionated script to allow running, more configuration is available in the NixOS module
> +  preFixup = ''
> +    makeWrapper "${lib.getExe python3Packages.gunicorn}" "$out/bin/catask" \
> +      --add-flags "-w" \
> +      --add-flags "4" \

I would remove the default for worker
