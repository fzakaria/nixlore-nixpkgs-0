From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] critiq: init at 1.12.6
Date: Sat, 21 Mar 2026 05:50:35 +0000
Message-ID: <501812.rc2969165482@nixpkgs.nixlore.dev>
In-Reply-To: <501812.patch.44276b8b4feb@nixpkgs.nixlore.dev>
References: <501812@nixpkgs.nixlore.dev> <501812.patch.44276b8b4feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501812#discussion_r2969165482
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/critiq/package.nix b/pkgs/by-name/cr/critiq/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  + lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
> +    mkdir --parents "$out"/Applications
> +    cp --recursive . "$out"/Applications/Critiq.app
> +    cat >"$out"/bin/critiq <<'EOF'
> +    #!/usr/bin/env sh
> +    exec "${placeholder "out"}/Applications/Critiq.app/Contents/MacOS/Critiq" "$@"
> +    EOF
> +    chmod +x "$out"/bin/critiq

I tried to use `makeWrapper` for this, but it won't work.
