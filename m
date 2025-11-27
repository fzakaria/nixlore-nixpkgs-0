From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mklittlefs: init at 4.1.0
Date: Thu, 27 Nov 2025 19:29:55 +0000
Message-ID: <450086.rc2569839890@nixpkgs.nixlore.dev>
In-Reply-To: <450086.patch.0d463c7f0a20@nixpkgs.nixlore.dev>
References: <450086@nixpkgs.nixlore.dev> <450086.patch.0d463c7f0a20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450086#discussion_r2569839890
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mklittlefs/package.nix b/pkgs/by-name/mk/mklittlefs/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    "CPPFLAGS=-DLFS_NAME_MAX=255"
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    ./run_tests.sh tests || true

```suggestion
    runHook preCheck

    ./run_tests.sh tests || true

    runHook postCheck
```
