From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alice-tools: move to by-name, modernize
Date: Tue, 30 Dec 2025 12:11:06 +0000
Message-ID: <474910.rc2652876160@nixpkgs.nixlore.dev>
In-Reply-To: <474910.rc2651104876@nixpkgs.nixlore.dev>
References: <474910@nixpkgs.nixlore.dev> <474910.rc2651104876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474910#discussion_r2652876160
X-GitHub-Login: phanirithvij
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

I think its fine to change it to nix-update-script. I don't understand why this change can be considered controversial.

```console
$ rg gitUpdater --files-with-matches | wc -l
802
$ rg nix-update-script --files-with-matches | wc -l
3151
```
