From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Catask: init at 2.7.0 and module
Date: Thu, 26 Mar 2026 20:47:08 +0000
Message-ID: <483167.rc2997587039@nixpkgs.nixlore.dev>
In-Reply-To: <483167.patch.ee3f8f270b1a@nixpkgs.nixlore.dev>
References: <483167@nixpkgs.nixlore.dev> <483167.patch.ee3f8f270b1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483167#discussion_r2997587039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catask/package.nix b/pkgs/by-name/ca/catask/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  preFixup = ''
> +    makeWrapper "${lib.getExe python3Packages.gunicorn}" "$out/bin/catask" \
> +      --add-flags "-w" \
> +      --add-flags "4" \
> +      --add-flags "--pythonpath" \
> +      --add-flags "$out/share/catask" \
> +      --add-flags "app:app" \
> +      --prefix PATH : "${lib.makeBinPath finalAttrs.propagatedBuildInputs}"

Why do we not build a python env and use that here instead of propagating?
