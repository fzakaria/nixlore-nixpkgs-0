From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] within: init at 1.1.4
Date: Fri, 26 Jun 2026 10:11:49 +0000
Message-ID: <450469.rc3480677610@nixpkgs.nixlore.dev>
In-Reply-To: <450469.patch.9822b4ff4b12@nixpkgs.nixlore.dev>
References: <450469@nixpkgs.nixlore.dev> <450469.patch.9822b4ff4b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450469#discussion_r3480677610
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/within/package.nix b/pkgs/by-name/wi/within/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  preVersionCheck = ''
> +    versionCheckProgram=$(type -P echo)
> +    versionCheckProgramArg=$(head -n 1 CHANGELOG.md)
> +  '';
> +
> +  dontVersionCheck = lib.hasInfix "unstable" finalAttrs.version;
> +

Could we add a `passthru.updateScript` and add some functionality tests under `passthru.tests`? We could automate the updating then.
