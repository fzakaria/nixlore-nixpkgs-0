From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glang: init at 0.2.0
Date: Sun, 18 Oct 2026 10:33:45 +0000
Message-ID: <453737.rc4306685407@nixpkgs.nixlore.dev>
In-Reply-To: <453737.patch.a49f727233c7@nixpkgs.nixlore.dev>
References: <453737@nixpkgs.nixlore.dev> <453737.patch.a49f727233c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453737#discussion_r4306685407
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glang/package.nix b/pkgs/by-name/gl/glang/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckKeepEnvironment = [ "HOME" ];
> +  # On every start glang creates ~/.glang and downloads glang-lib unless its
> +  # registry already lists it.  Provide a writable HOME with a stub entry so
> +  # the check works offline and in the Darwin sandbox.
> +  preVersionCheck = ''
> +    export HOME=$(mktemp -d)

This should be able to be replaced with `writableTmpDirAsHomeHook`.
