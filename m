From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages: fix darwin test failures
Date: Tue, 20 Jan 2026 13:09:51 +0000
Message-ID: <481916.rc2708292714@nixpkgs.nixlore.dev>
In-Reply-To: <481916.patch.f2784b7205f4@nixpkgs.nixlore.dev>
References: <481916@nixpkgs.nixlore.dev> <481916.patch.f2784b7205f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481916#discussion_r2708292714
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simple-parsing/default.nix b/pkgs/development/python-modules/simple-parsing/default.nix
> @@ -57,17 +58,22 @@ buildPythonPackage rec {
> [...]
> +      pytest-regressions
> +      pytestCheckHook
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [ orion ];
>  
>    pytestFlags = [ "--benchmark-disable" ];
>  
> +  preCheck = ''

```suggestion
  # Prevents 'Fatal Python error: Aborted' on darwin during checkPhase
  preCheck = ''
```
