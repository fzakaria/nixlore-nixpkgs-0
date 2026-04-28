From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.prefect: 3.5.0 -> 3.7.0
Date: Tue, 28 Apr 2026 16:37:05 +0000
Message-ID: <514306.rc3155747278@nixpkgs.nixlore.dev>
In-Reply-To: <514306.patch.c69e85dc5553@nixpkgs.nixlore.dev>
References: <514306@nixpkgs.nixlore.dev> <514306.patch.c69e85dc5553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514306#discussion_r3155747278
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
> @@ -0,0 +1,267 @@
> [...]
> +        "^(\\d+\\.\\d+\\.\\d+)$"
> +      ];
> +    };
> +  };
> +
> +  # ImportError: cannot import name '_build_info' from partially initialized module 'prefect' (most likely due to a circular import)
> +  # pytest.PytestConfigWarning: Failed to import filter module 'prefect': ignore:Runner\.execute_flow_run has been deprecated:prefect._internal.compatibility.deprecated.PrefectDeprecationWarning
> +  doCheck = false;

Does it work if you do
```
preCheck = ''
  rm -r prefect
'';
```
?
