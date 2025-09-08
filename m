From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdsf: remove cargoCheck to fix build failure; 0.10.5 -> 0.10.6
Date: Mon, 08 Sep 2025 17:04:12 +0000
Message-ID: <441230.rc2330838242@nixpkgs.nixlore.dev>
In-Reply-To: <441230.patch.8568f9ab19f6@nixpkgs.nixlore.dev>
References: <441230@nixpkgs.nixlore.dev> <441230.patch.8568f9ab19f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441230#discussion_r2330838242
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdsf/package.nix b/pkgs/by-name/md/mdsf/package.nix
> @@ -16,52 +16,17 @@ rustPlatform.buildRustPackage {
> [...]
> +  cargoHash = "sha256-qwROKSUiTvBix3mxnwtoS9pTlemi9U7oCa/nlERq9sw=";
>  
>    nativeInstallCheckInputs = [ versionCheckHook ];
> +  doCheck = false;
>    doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/mdsf --version
> +  '';

The custom installCheckPhase is redundant since versionCheckHook is already configured and will perform the same version check automatically.
```suggestion

```
