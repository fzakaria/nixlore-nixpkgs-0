From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Thu, 27 Nov 2025 19:26:03 +0000
Message-ID: <455502.rc2569834607@nixpkgs.nixlore.dev>
In-Reply-To: <455502.rc2555997603@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.rc2555997603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2569834607
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  nativeInstallCheckInputs = [
> +    cacert
> +    versionCheckHook
> +  ];
> +  # Built-in SQLite support is only available in Node.js 22+, and required to run the tests.
> +  preInstallCheck = lib.optional (lib.versionAtLeast nodejs.version "22") ''
> +    # Exclude test files that require internet access.
> +    NOCK_ENV=replay yarn test --reporter tap --exclude tests/config.test.ts --exclude tests/Use.test.ts

You have to use it outside of bash.
