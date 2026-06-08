From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.croniter: 6.0.0 -> 6.2.4
Date: Mon, 08 Jun 2026 07:33:20 +0000
Message-ID: <529086.rc3371474731@nixpkgs.nixlore.dev>
In-Reply-To: <529086.patch.0595fb2f6b21@nixpkgs.nixlore.dev>
References: <529086@nixpkgs.nixlore.dev> <529086.patch.0595fb2f6b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529086#discussion_r3371474731
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/croniter/default.nix b/pkgs/development/python-modules/croniter/default.nix
> @@ -1,43 +1,75 @@
> [...]
> +    substituteInPlace pyproject.toml \
> +      --replace '"packaging==26.0"' '"packaging>=26.0"' \
> +      --replace '"trove-classifiers==2026.1.14.14"' '"trove-classifiers>=2026.1.14.14"'
> +  '';
> +
>    pythonImportsCheck = [ "croniter" ];
>  
> +  doInstallCheck = true;

For historical reasons, `buildPythonPackage` maps `doCheck` to `doInstallCheck` and drop the user-specified `doInstallCheck`.

The tests still run as `buildPythonPackage` defaults to do the check.

I think the `doCheck -> doInstallCheck` historical burden should one day be cleared, and I'm pushing #379602 to make it happen. Before that, let's just avoid `doInstallCheck = true`.

```suggestion
```
