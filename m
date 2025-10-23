From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tuliprox: init at 3.1.7
Date: Thu, 23 Oct 2025 05:11:10 +0000
Message-ID: <453861.rc2453937812@nixpkgs.nixlore.dev>
In-Reply-To: <453861.patch.effa71d5385e@nixpkgs.nixlore.dev>
References: <453861@nixpkgs.nixlore.dev> <453861.patch.effa71d5385e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453861#discussion_r2453937812
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuliprox/package.nix b/pkgs/by-name/tu/tuliprox/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    binaryen
> +    dart-sass
> +  ];
> +
> +  # Needed to get openssl-sys to use pkg-config.
> +  OPENSSL_NO_VENDOR = 1;
> +  OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
> +  OPENSSL_DIR = "${lib.getDev openssl}";

```suggestion
  env = {
    OPENSSL_NO_VENDOR = 1;
    OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
    OPENSSL_DIR = "${lib.getDev openssl}";
  };
```
