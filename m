From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.prettier.prettier-vscode: init at 12.0.7
Date: Sun, 28 Dec 2025 18:13:37 +0000
Message-ID: <468193.rc2649848630@nixpkgs.nixlore.dev>
In-Reply-To: <468193.rc2617204701@nixpkgs.nixlore.dev>
References: <468193@nixpkgs.nixlore.dev> <468193.rc2617204701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468193#discussion_r2649848630
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/prettier.prettier-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/prettier.prettier-vscode/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    nativeBuildInputs = [
> +      nodejs
> +      nodejs.python
> +      npmHooks.npmConfigHook
> +    ]
> +    ++ lib.optionals (!stdenv.isDarwin) [
> +      pkg-config
> +      libsecret

libsecret is required by project's devDependencies -> @vscode/vsce -> keytar, and vsce is used to build vsix, not runtime dependencies.
