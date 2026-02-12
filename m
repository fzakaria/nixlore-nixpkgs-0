From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-linux-shell: init at 1.0.0-beta.13
Date: Thu, 12 Feb 2026 16:45:54 +0000
Message-ID: <468728.rc2799940623@nixpkgs.nixlore.dev>
In-Reply-To: <468728.patch.8a0debedb2cc@nixpkgs.nixlore.dev>
References: <468728@nixpkgs.nixlore.dev> <468728.patch.8a0debedb2cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468728#discussion_r2799940623
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stremio-linux-shell/package.nix b/pkgs/by-name/st/stremio-linux-shell/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    mv $out/bin/stremio-linux-shell $out/bin/stremio
> +  '';
> +
> +  # Node.js is required to run `server.js`
> +  # Add to `gappsWrapperArgs` to avoid two layers of wrapping.
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib" \

Should probably use `addDriverRunpath` instead. Either the setup hook or the runpath attr.
