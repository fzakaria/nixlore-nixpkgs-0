From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 08:19:24 +0000
Message-ID: <447265.rc2390292225@nixpkgs.nixlore.dev>
In-Reply-To: <447265.patch.6ea57741517b@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev> <447265.patch.6ea57741517b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#discussion_r2390292225
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -1,63 +1,103 @@
> [...]
>    ];
>    versionCheckKeepEnvironment = [ "HOME" ];
>    versionCheckProgramArg = "--version";
> +  doInstallCheck = true;
>  
> -  passthru.updateScript = ./update.sh;
> +  passthru.updateScript = writeShellScript "update-claude-code" ''
> +    #!/usr/bin/env nix-shell

I don't think this will work, because `writeShellScript` also prepends a shebang, so this line and the next will probably be ignored?
