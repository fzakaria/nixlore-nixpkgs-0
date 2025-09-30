From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 05:07:05 +0000
Message-ID: <447265.rc2389862167@nixpkgs.nixlore.dev>
In-Reply-To: <447265.rc2389860710@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev> <447265.rc2389860710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#discussion_r2389862167
X-GitHub-Login: mirkolenz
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

I moved it inside the derivation to reuse the s3 bucket address. Should I extract it anyway?
