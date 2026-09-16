From: "utopiatopia" <utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Wed, 16 Sep 2026 13:08:34 +0000
Message-ID: <557198.rc4026374693@nixpkgs.nixlore.dev>
In-Reply-To: <557198.patch.9e84c115a92e@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev> <557198.patch.9e84c115a92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#discussion_r4026374693
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out
> +      cp -R node_modules $out/
> +      runHook postInstall
> +    '';
> +    outputHashMode = "recursive";
> +    outputHash = "sha256-2mUUbnXwcLgQbd6Els4vaDBDehOCdYaEORvhc70L7Kg=";

```suggestion
    outputHash = if (stdenv.hostPlatform.isLinux)
    "sha256-2mUUbnXwcLgQbd6Els4vaDBDehOCdYaEORvhc70L7Kg=" # Linux
    else "sha256-4vyENUcqbXiJAMZvROKxlT2KBYVC9MUfE9EtTewrsCY="; # Darwin
```

Or something similar. Probably should create an `passthru.updateScript` for this.
