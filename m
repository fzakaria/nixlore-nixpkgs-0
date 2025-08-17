From: "mattfield" <mattfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kratix: init at 0.7.0
Date: Sun, 17 Aug 2025 14:45:05 +0000
Message-ID: <434305.rc2280908231@nixpkgs.nixlore.dev>
In-Reply-To: <434305.rc2280644224@nixpkgs.nixlore.dev>
References: <434305@nixpkgs.nixlore.dev> <434305.rc2280644224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434305#discussion_r2280908231
X-GitHub-Login: mattfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kratix/package.nix b/pkgs/by-name/kr/kratix/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  subPackages = [ "cmd/kratix" ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/kratix";
> +  versionCheckProgramArg = "--version";

The default is to try `--help` first and then `--version` or variants thereof. I've updated the PR to only use `--version` to as to avoid the unnecessary `--help` check or output.
