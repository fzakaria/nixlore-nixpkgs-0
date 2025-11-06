From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Thu, 06 Nov 2025 19:07:22 +0000
Message-ID: <455502.rc2500452167@nixpkgs.nixlore.dev>
In-Reply-To: <455502.patch.bd94b227ae29@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.patch.bd94b227ae29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2500452167
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  nativeInstallCheckInputs = [
> +    cacert
> +    versionCheckHook
> +  ];
> +  preInstallCheck = ''
> +    substituteInPlace tests/_runCli.ts --replace-fail 'require.resolve(`../dist/corepack.js`)' "'$out/bin/corepack'"
> +    substituteInPlace tests/main.test.ts --replace-fail 'npath.dirname(__dirname)' "'$out'"
> +    substituteInPlace tests/Enable.test.ts --replace-fail 'skipIf(process.platform === `win32`)' 'skip'

Do this in postPatch and add a coment with the reason for the third one.
