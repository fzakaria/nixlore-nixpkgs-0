From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-c8y-cli: init at 2.56.0
Date: Mon, 07 Sep 2026 17:48:24 +0000
Message-ID: <560884.rc3951801085@nixpkgs.nixlore.dev>
In-Reply-To: <560884.patch.8a8caca6b617@nixpkgs.nixlore.dev>
References: <560884@nixpkgs.nixlore.dev> <560884.patch.8a8caca6b617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560884#discussion_r3951801085
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-c8y-cli/package.nix b/pkgs/by-name/go/go-c8y-cli/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  # can't use versionCheckHook because c8y needs a writable HOME
> +  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    export HOME=$(mktemp -d)
> +    export C8Y_SETTINGS_CI=true
> +    $out/bin/c8y version --select version | grep -F "${finalAttrs.version}"

lets just use `versionCheckHook`. you can do it, you just have to add
` versionCheckKeepEnvironment = [ "HOME" ];`
