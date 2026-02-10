From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balatro-mod-manager: init at 0.4.0
Date: Tue, 10 Feb 2026 15:49:50 +0000
Message-ID: <488158.rc2788772435@nixpkgs.nixlore.dev>
In-Reply-To: <488158.patch.4fba5ba083c9@nixpkgs.nixlore.dev>
References: <488158@nixpkgs.nixlore.dev> <488158.patch.4fba5ba083c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488158#discussion_r2788772435
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro-mod-manager/package.nix b/pkgs/by-name/ba/balatro-mod-manager/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +    cp -r ${finalAttrs.nodeModules}/node_modules .
> +    chmod -R +w node_modules
> +    patchShebangs node_modules
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    cargo tauri build --verbose --no-bundle

See the [Tauri Hook](https://nixos.org/manual/nixpkgs/unstable/#tauri-hook) documentation. Overriding the `buildPhase` is unnecessary.
