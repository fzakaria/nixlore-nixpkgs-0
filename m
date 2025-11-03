From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-plugins: init at 0.2.3
Date: Mon, 03 Nov 2025 14:54:42 +0000
Message-ID: <443828.rc2486770087@nixpkgs.nixlore.dev>
In-Reply-To: <443828.rc2486661198@nixpkgs.nixlore.dev>
References: <443828@nixpkgs.nixlore.dev> <443828.rc2486661198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443828#discussion_r2486770087
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-tabs/package.nix b/pkgs/by-name/md/mdbook-tabs/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  cargoHash = "sha256-/UM85Lhq52MFTjczPRuXENPJOQkjiHLWGPPW/VD9kBQ=";
> +
> +  nativeBuildInputs = [
> +    perl
> +  ];
> +
> +  cargoBuildFlags = [

i think `mainProgram` is required for `versionCheckHook`

if we drop that, `versionCheckHook` will try to run `mdbook-plugins` (which does not exist)

so either we need to keep `mainProgram` or add some additional code to tell what to run in install check phase
