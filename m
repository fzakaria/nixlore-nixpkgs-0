From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wandb: 0.26.1 -> 0.27.0; python3Packages.cwsandbox: init at 0.23.0
Date: Fri, 15 May 2026 03:30:06 +0000
Message-ID: <520058.rc3245697540@nixpkgs.nixlore.dev>
In-Reply-To: <520058.rc3244074529@nixpkgs.nixlore.dev>
References: <520058@nixpkgs.nixlore.dev> <520058.rc3244074529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520058#discussion_r3245697540
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -120,13 +121,15 @@ let
> [...]
>  
>      # The original build script renames the library:
>      # https://github.com/wandb/wandb/blob/v0.26.0/parquet-rust-wrapper/build.sh#L37-L68
>      postInstall = ''
>        mv $out/lib/libarrow_rs_wrapper${sharedLibrary} $out/lib/${libRustParquet}
>      '';
> +
> +    __darwinAllowLocalNetworking = true;

ah gotcha, thanks. didn't realize this was common
