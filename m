From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Fri, 15 Aug 2025 10:57:20 +0000
Message-ID: <431307.rc2278794068@nixpkgs.nixlore.dev>
In-Reply-To: <431307.patch.05f54c4d89a3@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev> <431307.patch.05f54c4d89a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#discussion_r2278794068
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
> @@ -110,19 +111,25 @@ stdenv.mkDerivation {
> [...]
>    passthru = {
> -    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
> +    updateScript = nix-update-script {
> +      extraArgs = [
> +        "flameshot"
> +        "--version-regex=v([0-9]+\\.[0-9]+\\.[0-9]+)"
> +      ];
> +    };

When the source is specified by a git tag, usually we don't need to specify extra args:
```suggestion
    updateScript = nix-update-script { };
```

I tested by downgrading to 13.0.0 then running the update script
