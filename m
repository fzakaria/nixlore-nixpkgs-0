From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foldersync-desktop: init at 2.8.5
Date: Wed, 14 Jan 2026 23:47:56 +0000
Message-ID: <475273.rc2692464804@nixpkgs.nixlore.dev>
In-Reply-To: <475273.patch.a8b66ca4869a@nixpkgs.nixlore.dev>
References: <475273@nixpkgs.nixlore.dev> <475273.patch.a8b66ca4869a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475273#discussion_r2692464804
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foldersync-desktop/package.nix b/pkgs/by-name/fo/foldersync-desktop/package.nix
> @@ -0,0 +1,206 @@
> [...]
> +      url = "https://github.com/tacitdynamics/foldersync-desktop-production/releases/download/${version}/foldersync-desktop-${version}-mac-amd64.zip";
> +      hash = "sha256-rWZPjgLqbRjMzvigBoF8F2XYqRCNHKJUsCffnbEaEgs=";
> +    };
> +    aarch64-darwin = {
> +      url = "https://github.com/tacitdynamics/foldersync-desktop-production/releases/download/${version}/foldersync-desktop-${version}-mac-aarch64.zip";
> +      hash = "sha256-uEopiDsJVKxws3nVdxEzR78AVuYqsHyKqAK669wronU=";
> +    };
> +  };

```suggestion
    sources = {
      x86_64-linux = {
        arch = "linux-amd64";
        hash = "...";
      };
      aarch64-linux = {
        arch = "linux-aarch64";
        hash = "...";
      };
      x86_64-darwin = {
        arch = "mac-amd64";
        hash = "...";
      };
      aarch64-darwin = {
        arch = "mac-aarch64";
        hash = "...";
      };
    };
```
