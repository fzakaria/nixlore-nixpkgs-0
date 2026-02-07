From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serverpod_cli: init at 3.3.1
Date: Sat, 07 Feb 2026 03:46:38 +0000
Message-ID: <487828.rc2776938659@nixpkgs.nixlore.dev>
In-Reply-To: <487828@nixpkgs.nixlore.dev>
References: <487828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487828#discussion_r2776938659
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serverpod-cli/package.nix b/pkgs/by-name/se/serverpod-cli/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    # Relative path overrides in the monorepo break the Nix build which expects
> +    # all dependencies to be resolved via the lockfile.
> +    yq -i 'del(.dependency_overrides)' pubspec.yaml
> +  '';
> +
> +  passthru = {
> +    updateScript = ./update.sh;
> +  };

```suggestion
  passthru.updateScript = ./update.sh;
```
