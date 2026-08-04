From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.chrischinchilla.vscode-pandoc: build from source
Date: Tue, 04 Aug 2026 13:39:05 +0000
Message-ID: <549024.rc3713045882@nixpkgs.nixlore.dev>
In-Reply-To: <549024.patch.5fe82392be89@nixpkgs.nixlore.dev>
References: <549024@nixpkgs.nixlore.dev> <549024.patch.5fe82392be89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549024#discussion_r3713045882
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/chrischinchilla.vscode-pandoc/default.nix b/pkgs/applications/editors/vscode/extensions/chrischinchilla.vscode-pandoc/default.nix
> @@ -1,30 +1,71 @@
> [...]
> +      runHook postBuild
> +    '';
> +    dontInstall = true;
> +  });
> +in
> +vscode-utils.buildVscodeExtension (finalAttrs: {
> +  pname = "chrischinchilla-vscode-pandoc";
> +  inherit (finalAttrs.src) version;

`src`'s version should inherit from the version here, not the other way round.
