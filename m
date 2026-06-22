From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-patina: init at 1.7.0
Date: Mon, 22 Jun 2026 07:18:13 +0000
Message-ID: <530825.rc3450410252@nixpkgs.nixlore.dev>
In-Reply-To: <530825.patch.df57414e817c@nixpkgs.nixlore.dev>
References: <530825@nixpkgs.nixlore.dev> <530825.patch.df57414e817c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530825#discussion_r3450410252
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-patina/package.nix b/pkgs/by-name/zs/zsh-patina/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  meta = {
> +    description = "Zsh syntax highlighter";
> +    homepage = "https://github.com/michel-kraemer/zsh-patina";
> +    changelog = "https://github.com/michel-kraemer/zsh-patina/blob/${finalAttrs.src.tag}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/michel-kraemer/zsh-patina/blob/v${finalAttrs.version}/CHANGELOG.md";
```

Otherwise it won't eval when user override src to use a specific rev.
