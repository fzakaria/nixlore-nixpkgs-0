From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] critiq: init at 1.12.6
Date: Fri, 22 May 2026 23:18:39 +0000
Message-ID: <501812.rc3291596267@nixpkgs.nixlore.dev>
In-Reply-To: <501812.rc2969165482@nixpkgs.nixlore.dev>
References: <501812@nixpkgs.nixlore.dev> <501812.rc2969165482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501812#discussion_r3291596267
X-GitHub-Login: SuperSandro2000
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

You probably want to use wrapProgram and makeBinaryWrapper
