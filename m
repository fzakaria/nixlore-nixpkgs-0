From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdsf: remove cargoCheck to fix build failure; 0.10.5 -> 0.10.6
Date: Fri, 12 Sep 2025 15:55:48 +0000
Message-ID: <441230.rc2344677849@nixpkgs.nixlore.dev>
In-Reply-To: <441230.patch.8568f9ab19f6@nixpkgs.nixlore.dev>
References: <441230@nixpkgs.nixlore.dev> <441230.patch.8568f9ab19f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441230#discussion_r2344677849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdsf/package.nix b/pkgs/by-name/md/mdsf/package.nix
> @@ -16,51 +16,13 @@ rustPlatform.buildRustPackage {
> [...]
> -    # The following tests try to interact with stdin
> -    "--skip=verify::success_with_formatted_input_stdin"
> -    "--skip=verify::supports_log_level_argument"
> -  ];
> +  cargoHash = "sha256-qwROKSUiTvBix3mxnwtoS9pTlemi9U7oCa/nlERq9sw=";
>  
>    nativeInstallCheckInputs = [ versionCheckHook ];
> +  doCheck = false;

```suggestion
  # many tests fail for various reasons of which most depend on the build sandbox
  doCheck = false;

  nativeInstallCheckInputs = [ versionCheckHook ];
```
