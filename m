From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: 2.1.0.5 -> 2.2.0.1, build from source, add update script
Date: Sun, 14 Dec 2025 20:52:03 +0000
Message-ID: <467649.rc2617478141@nixpkgs.nixlore.dev>
In-Reply-To: <467649.patch.9c3b835d6cee@nixpkgs.nixlore.dev>
References: <467649@nixpkgs.nixlore.dev> <467649.patch.9c3b835d6cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467649#discussion_r2617478141
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
> @@ -1,82 +1,104 @@
> [...]
> +  dotnet-runtime = dotnetCorePackages.aspnetcore_8_0;
> +
> +  enableParallelBuilding = false;
> +
>    nativeBuildInputs = [
>      autoPatchelfHook
> -    makeBinaryWrapper
>    ];

patchelf doesn't work on Darwin, because Darwin doesn't use ELF.

```suggestion
nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
```
