From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmc-cli: 1.1.3 -> 1.2.0
Date: Fri, 13 Nov 2026 20:55:04 +0000
Message-ID: <586303.rc4568564534@nixpkgs.nixlore.dev>
In-Reply-To: <586303.patch.a6df844588e5@nixpkgs.nixlore.dev>
References: <586303@nixpkgs.nixlore.dev> <586303.patch.a6df844588e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586303#discussion_r4568564534
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tm/tmc-cli/package.nix b/pkgs/by-name/tm/tmc-cli/package.nix
> @@ -3,31 +3,60 @@
> [...]
> +    boringssl
> +  ];
> +
> +  env = {
> +    LIBCLANG_PATH = "${libclang.lib}/lib";
> +    BORING_BSSL_PATH = boringssl;
> +    BORING_BSSL_INCLUDE_PATH = "${boringssl.dev}/include";
> +  };

```suggestion
  env = {
    LIBCLANG_PATH = "${lib.getLib libclang}/lib";
    BORING_BSSL_PATH = boringssl;
    BORING_BSSL_INCLUDE_PATH = "${lib.getDev boringssl}/include";
  };
```
