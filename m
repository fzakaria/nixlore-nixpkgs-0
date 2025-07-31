From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrtag: init at 0.15.0
Date: Thu, 31 Jul 2025 02:17:45 +0000
Message-ID: <429725.rc2244202336@nixpkgs.nixlore.dev>
In-Reply-To: <429725.patch.5407242cb19e@nixpkgs.nixlore.dev>
References: <429725@nixpkgs.nixlore.dev> <429725.patch.5407242cb19e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429725#discussion_r2244202336
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrtag/package.nix b/pkgs/by-name/wr/wrtag/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "sentriz";
> +    repo = "wrtag";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-ev/dfj6WpBZzOaN1RXHcEmkd2pVLX92J/VhoMXYGPPw=";
> +  };
> +
> +  vendorHash = "sha256-es6pfWw3NqKKV9jfsgQhEU6IbWeptqbP0yvum/BxOuI=";
> +

```suggestion

  passthru.updateScript = nix-update-script { };
  passthru.tests.version = testers.testVersion {
    package = finalAttrs.finalPackage;
    command = "wrtag --version";
  };

```
