From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] function-runner: 9.0.0 -> 9.1.2
Date: Sun, 10 May 2026 15:03:27 +0000
Message-ID: <517386.rc3215039397@nixpkgs.nixlore.dev>
In-Reply-To: <517386.patch.5a6945caae15@nixpkgs.nixlore.dev>
References: <517386@nixpkgs.nixlore.dev> <517386.patch.5a6945caae15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517386#discussion_r3215039397
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/function-runner/package.nix b/pkgs/by-name/fu/function-runner/package.nix
> @@ -2,20 +2,42 @@
> [...]
> +    "--skip=tests::run_wasm_api_v2_function"
> +  ];
> +
> +  env = {
> +    OPENSSL_NO_VENDOR = 1;
> +    OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
> +    OPENSSL_DIR = "${lib.getDev openssl}";
> +  };

```suggestion
  env.OPENSSL_NO_VENDOR = 1;
```

Reason is below.
