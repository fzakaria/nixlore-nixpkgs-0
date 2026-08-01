From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swig: fix cross-compilation
Date: Sat, 01 Aug 2026 15:22:52 +0000
Message-ID: <544392.rc3695900075@nixpkgs.nixlore.dev>
In-Reply-To: <544392.patch.6d980c226487@nixpkgs.nixlore.dev>
References: <544392@nixpkgs.nixlore.dev> <544392.patch.6d980c226487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544392#discussion_r3695900075
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swig/package.nix b/pkgs/by-name/sw/swig/package.nix
> @@ -20,13 +20,13 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-jsi83v9sg0n5kUfDACqdNAS2VuLSyxv+pe2LRcO4Khc=";
>    };
>  
> +  PCRE2_CONFIG = "${pcre2.dev}/bin/pcre2-config";

```suggestion
  env.PCRE2_CONFIG = "${pcre2.dev}/bin/pcre2-config";
```

Environment variables should be put into `env` as we are trying to move towards enabling `__structuredAttrs` in the future globally.
