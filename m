From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-cli: init at 0.1.1
Date: Sun, 05 Apr 2026 23:37:24 +0000
Message-ID: <490230.rc3037498304@nixpkgs.nixlore.dev>
In-Reply-To: <490230.patch.391fc2d71a73@nixpkgs.nixlore.dev>
References: <490230@nixpkgs.nixlore.dev> <490230.patch.391fc2d71a73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490230#discussion_r3037498304
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playwright-cli/package.nix b/pkgs/by-name/pl/playwright-cli/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = writeShellScript "version-check" ''
> +    "$1" --version >/dev/null
> +    echo "${finalAttrs.version}"
> +  '';
> +  versionCheckProgramArg = "${placeholder "out"}/bin/playwright-cli";

This is just deceiving oneself. You can even replace `"$1" --version` with `false`, and the check will still succeed.
