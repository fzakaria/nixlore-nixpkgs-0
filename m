From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Thu, 02 Apr 2026 22:50:41 +0000
Message-ID: <506150.rc3030716759@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3030716759
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    install -D "$src" "$out/bin/mpm"

`installPhase` should run the standard hooks (`runHook preInstall`/`postInstall`) so common packaging hooks can be injected via overrides. Also consider using an explicit mode (e.g. `install -Dm755`) for clarity when installing a binary into `$out/bin`.
```suggestion
    runHook preInstall

    install -Dm755 "$src" "$out/bin/mpm"

    runHook postInstall
```
