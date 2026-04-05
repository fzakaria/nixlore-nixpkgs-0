From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termframe: init at 0.8.5
Date: Sun, 05 Apr 2026 18:34:24 +0000
Message-ID: <506863.rc3037201043@nixpkgs.nixlore.dev>
In-Reply-To: <506863.patch.c51e86be7594@nixpkgs.nixlore.dev>
References: <506863@nixpkgs.nixlore.dev> <506863.patch.c51e86be7594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506863#discussion_r3037201043
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termframe/package.nix b/pkgs/by-name/te/termframe/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    hash = "sha256-HRknFiDqlfE5PlMb4Y+qiL46Hdi/50ka8RySPvUvgcY=";
> +  };
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  postInstall = ''

since we run the built executable, let's make sure it's runnable on the build platform (in case of cross-compilation)
```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
