From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.js-debug: init at 1.105.0
Date: Sun, 28 Dec 2025 18:22:41 +0000
Message-ID: <472736.rc2649852707@nixpkgs.nixlore.dev>
In-Reply-To: <472736.rc2649841531@nixpkgs.nixlore.dev>
References: <472736@nixpkgs.nixlore.dev> <472736.rc2649841531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472736#discussion_r2649852707
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.js-debug/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode.js-debug/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +      nodejs
> +      nodejs.python
> +      npmHooks.npmConfigHook
> +    ]
> +    ++ lib.optionals (!stdenv.isDarwin) [
> +      pkg-config
> +      libsecret
> +    ]

libsecret is required by project's devDependencies -> @vscode/vsce -> keytar, and vsce is used to build vsix, not runtime dependencies.

Why does placing it in nativeBuildInputs cause an error in this situation? I tested it and it works fine when placed in buildInputs.

Logically, it should be in nativeBuildInputs. However, the reality of testing tells me that it must be set in buildInputs.
