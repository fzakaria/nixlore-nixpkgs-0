From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 08:05:53 +0000
Message-ID: <447265.rc2390249368@nixpkgs.nixlore.dev>
In-Reply-To: <447265.rc2389860710@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev> <447265.rc2389860710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#discussion_r2390249368
X-GitHub-Login: markus1189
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

I like the re-use of the `bucket` and `manifestFile` in the update, so I think keep it
