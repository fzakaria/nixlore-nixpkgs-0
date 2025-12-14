From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urdf-viz: init at 0.46.1
Date: Sun, 14 Dec 2025 18:58:15 +0000
Message-ID: <470290.rc2617402689@nixpkgs.nixlore.dev>
In-Reply-To: <470290.patch.661472f81c45@nixpkgs.nixlore.dev>
References: <470290@nixpkgs.nixlore.dev> <470290.patch.661472f81c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470290#discussion_r2617402689
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/urdf-viz/package.nix b/pkgs/by-name/ur/urdf-viz/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    {
> +      lockFileContents = fixupLockFile ./Cargo.lock;
> +    };
> +
> +  # Add all buildtime dependencies
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +  ];

patchelf doesn't work on Darwin, because Darwin doesn't use ELF.

```suggestion
  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
```
