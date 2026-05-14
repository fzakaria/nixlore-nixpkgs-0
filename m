From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpantom-lsp: init at 0.7.0
Date: Thu, 14 May 2026 09:47:45 +0000
Message-ID: <504192.rc3240510555@nixpkgs.nixlore.dev>
In-Reply-To: <504192.patch.0b46bb1b0a91@nixpkgs.nixlore.dev>
References: <504192@nixpkgs.nixlore.dev> <504192.patch.0b46bb1b0a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504192#discussion_r3240510555
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phpantom-lsp/package.nix b/pkgs/by-name/ph/phpantom-lsp/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  cargoHash = "sha256-pXP4qItYgmUXVx9XwMdS6WLVc5lP7P4VX9+0TbhYrUc=";
> +
> +  checkFlags = [
> +    "--test"
> +    "completion_inheritance"
> +  ];
> +
> +  nativeBuildInputs = [ versionCheckHook ];

```suggestion
  nativeInstallCheckInputs = [ versionCheckHook ];
```

Why did you put this in `nativeBuildInputs`? 🤔 This is only needed for the install check, not for the build, as per the docs I sent before 😅
