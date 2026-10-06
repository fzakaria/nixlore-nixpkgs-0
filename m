From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffle: init at 0.5.5
Date: Tue, 06 Oct 2026 13:41:55 +0000
Message-ID: <563908.rc4195988502@nixpkgs.nixlore.dev>
In-Reply-To: <563908.patch.d22a173d49eb@nixpkgs.nixlore.dev>
References: <563908@nixpkgs.nixlore.dev> <563908.patch.d22a173d49eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563908#discussion_r4195988502
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diffle/package.nix b/pkgs/by-name/di/diffle/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  npmPackFlags = [ "--ignore-scripts" ];
> +
> +  # The suite writes a fake `gh` into a temp directory and runs it through
> +  # `PATH`. Its `#!/usr/bin/env node` shebang cannot resolve in the build
> +  # sandbox, so point it at the node running the tests.
> +  postPatch = ''
> +    substituteInPlace test/server/prMode.test.ts \
> +      --replace-fail '#!/usr/bin/env node' '#!${lib.getExe' nodejs_24 "node"}'

I think `patchShebangs` is better here.
