From: "djedlajn" <djedlajn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mole-cleaner: init at 1.21.0
Date: Sat, 17 Jan 2026 11:13:08 +0000
Message-ID: <480523.rc2700958237@nixpkgs.nixlore.dev>
In-Reply-To: <480523.rc2696849642@nixpkgs.nixlore.dev>
References: <480523@nixpkgs.nixlore.dev> <480523.rc2696849642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480523#discussion_r2700958237
X-GitHub-Login: djedlajn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mole-cleaner/package.nix b/pkgs/by-name/mo/mole-cleaner/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +          gdu
> +        ]
> +      }"
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests.help = runCommand "mole-cleaner-test" { } ''

Can't use versionCheckHook - the script uses `set -u` and requires `HOME` to be set, which isn't available in the sandbox. The script runs fine when installed.
