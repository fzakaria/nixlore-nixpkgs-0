From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipekit: init at 6.65.5
Date: Sun, 24 May 2026 18:27:31 +0000
Message-ID: <522171.rc3295115982@nixpkgs.nixlore.dev>
In-Reply-To: <522171.patch.dde9088ecd10@nixpkgs.nixlore.dev>
References: <522171@nixpkgs.nixlore.dev> <522171.patch.dde9088ecd10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522171#discussion_r3295115982
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipekit/package.nix b/pkgs/by-name/pi/pipekit/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 pipekit -t $out/bin
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +

```suggestion
doCheck = true;

nativeCheckInputs = [ versionCheckHook ];
```

Not sure how this check applies to proprietary and not build software, but it might be useful. It just checks that `package --version` contains `version` to be sure it's the correct version.

Just don't forget to add `versionCheckHook` in the inputs
