From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {nixos/,}kvrocks: init at 2.15.0
Date: Sun, 22 Mar 2026 05:55:37 +0000
Message-ID: <494568.rc2971111533@nixpkgs.nixlore.dev>
In-Reply-To: <494568.patch.d15f46577cb1@nixpkgs.nixlore.dev>
References: <494568@nixpkgs.nixlore.dev> <494568.patch.d15f46577cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494568#discussion_r2971111533
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-kvrocks-exporter/package.nix b/pkgs/by-name/pr/prometheus-kvrocks-exporter/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +        # These tests require valid JSON in password files or valid certs
> +        "TestLoadPwdFile"
> +        "TestPasswordMap"
> +        "TestCreateClientTLSConfig"
> +        "TestGetServerCertificateFunc"
> +      ];
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];

This may be easier to understand:

```suggestion
    [ "-skip=^(${builtins.concatStringsSep "|" skippedTests})$" ];
```
