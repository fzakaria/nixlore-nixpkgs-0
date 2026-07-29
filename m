From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yet-another-cloudwatch-exporter: init at 0.67.0
Date: Wed, 29 Jul 2026 19:41:33 +0000
Message-ID: <547172.rc3677554980@nixpkgs.nixlore.dev>
In-Reply-To: <547172.patch.dde5a19ff85b@nixpkgs.nixlore.dev>
References: <547172@nixpkgs.nixlore.dev> <547172.patch.dde5a19ff85b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547172#discussion_r3677554980
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix b/pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X github.com/prometheus/common/version.Version=${version}"
> +  ];
> +
> +  # Smoke test the built binary.
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "version"; # yace uses a `version` subcommand, not --version

```suggestion
  versionCheckProgramArg = "version";
```
i think it's clear enough without the comment, other packages do this as well
