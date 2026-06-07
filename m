From: "fred-drake" <fred-drake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] traceway-cli: init at 1.8.14
Date: Sun, 07 Jun 2026 17:06:42 +0000
Message-ID: <528966.rc3369748165@nixpkgs.nixlore.dev>
In-Reply-To: <528966.rc3369516532@nixpkgs.nixlore.dev>
References: <528966@nixpkgs.nixlore.dev> <528966.rc3369516532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528966#discussion_r3369748165
X-GitHub-Login: fred-drake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traceway/package.nix b/pkgs/by-name/tr/traceway/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +      --bash <($out/bin/traceway completion bash) \
> +      --zsh <($out/bin/traceway completion zsh) \
> +      --fish <($out/bin/traceway completion fish)
> +  '';
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = [ "--version" ];

Removed — confirmed the hook tries `--version` first by default (`pkgs/by-name/ve/versionCheckHook/hook.sh`), so the arg was redundant.
