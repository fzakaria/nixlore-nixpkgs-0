From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkdns: init at 0.7.1
Date: Wed, 17 Dec 2025 10:13:54 +0000
Message-ID: <471386.rc2626427902@nixpkgs.nixlore.dev>
In-Reply-To: <471386.rc2624108236@nixpkgs.nixlore.dev>
References: <471386@nixpkgs.nixlore.dev> <471386.rc2624108236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471386#discussion_r2626427902
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkdns/package.nix b/pkgs/by-name/pk/pkdns/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-2bLOl4xDSoNwmGzaaGVmjlzifJjftRID5iSof4D/SfU=";
> +  };
> +
> +  cargoHash = "sha256-sbJb+rdrabmbHsv9ijc/APvTtRrZHSrgAlSPzYrgLTc=";
> +
> +  doCheck = false;
> +

you can refer to https://aux-docs.pyrox.pages.gay/Nixpkgs/Hooks/versionCheckHook.section, for example:

```nix
  nativeInstallCheckInputs = [ versionCheckHook ];
  versionCheckProgramArg = "--version";
  doInstallCheck = true;
```

add it if possible
