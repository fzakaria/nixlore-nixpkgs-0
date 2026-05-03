From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] statix: use molybdenumsoftware fork
Date: Sun, 03 May 2026 11:57:19 +0000
Message-ID: <516044.rc3178072522@nixpkgs.nixlore.dev>
In-Reply-To: <516044.rc3178069980@nixpkgs.nixlore.dev>
References: <516044@nixpkgs.nixlore.dev> <516044.rc3178069980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516044#discussion_r3178072522
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statix/package.nix b/pkgs/by-name/st/statix/package.nix
> @@ -3,44 +3,35 @@
> [...]
> -  doInstallCheck = true;
> -  nativeInstallCheckInputs = [ versionCheckHook ];
> -  versionCheckProgramArg = "--version";
> -
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = unstableGitUpdater {
> +    branch = "master";
> +  };

By the way, since it is the fork maintained by @mightyiam, would it be possible to implement real versioning in it?
