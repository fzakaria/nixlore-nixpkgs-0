From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 05:05:46 +0000
Message-ID: <447265.rc2389860710@nixpkgs.nixlore.dev>
In-Reply-To: <447265.patch.6ea57741517b@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev> <447265.patch.6ea57741517b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#discussion_r2389860710
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -1,63 +1,102 @@
> [...]
> +    writableTmpDirAsHomeHook
>    ];
>    versionCheckKeepEnvironment = [ "HOME" ];
>    versionCheckProgramArg = "--version";
> +  doInstallCheck = true;
>  
> -  passthru.updateScript = ./update.sh;
> +  passthru.updateScript = writeShellScript "update-claude-code" ''

move it to update.sh and keep the script `nix-update vscode-extensions.anthropic.claude-code --use-update-script --version "$version"`
Also, add `--pure` command for nix-shell
