From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbstck-dl: init at 0.10.1
Date: Sun, 12 Jul 2026 16:35:06 +0000
Message-ID: <541048.rc3566686680@nixpkgs.nixlore.dev>
In-Reply-To: <541048.patch.1813443cd0c4@nixpkgs.nixlore.dev>
References: <541048@nixpkgs.nixlore.dev> <541048.patch.1813443cd0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541048#discussion_r3566686680
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbstck-dl/package.nix b/pkgs/by-name/sb/sbstck-dl/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-mwjPFn0n/YmFLKyiyECnVuKJrT7hCzXVat48f99yCNE=";
> +  };
> +
> +  vendorHash = "sha256-eNcINIRo/g0LFoEkh1KBob/rQSdkTsSonUogHXwD770=";
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;

I generally prefer [`tester.testVersion`](https://nixos.org/manual/nixpkgs/stable/#tester-testVersion) because it does not add any compile-time overhead while achieving the same result.
