From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alice-tools: move to by-name, modernize
Date: Mon, 29 Dec 2025 14:33:34 +0000
Message-ID: <474910.rc2651104876@nixpkgs.nixlore.dev>
In-Reply-To: <474910.patch.8269f796304b@nixpkgs.nixlore.dev>
References: <474910@nixpkgs.nixlore.dev> <474910.patch.8269f796304b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474910#discussion_r2651104876
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alice-tools/package.nix b/pkgs/by-name/al/alice-tools/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "--version";
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };

There was no reason to change this. Don't force this on me.

```suggestion
  passthru.updateScript = gitUpdater { };
```
