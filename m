From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm-groovy-lint: init at 17.0.5
Date: Sat, 13 Jun 2026 03:22:38 +0000
Message-ID: <531136.rc3407309395@nixpkgs.nixlore.dev>
In-Reply-To: <531136.patch.fe14e362b27d@nixpkgs.nixlore.dev>
References: <531136@nixpkgs.nixlore.dev> <531136.patch.fe14e362b27d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531136#discussion_r3407309395
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npm-groovy-lint/package.nix b/pkgs/by-name/np/npm-groovy-lint/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/npm-groovy-lint \
> +      --prefix PATH : ${lib.makeBinPath [ jdk ]}

Please put this args in the `makeWrapperArgs` array so that the executable isn't double wrapped.
https://nixos.org/manual/nixpkgs/unstable/#npm-build-hook-example-snippet
