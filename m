From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-tui: fix build gcc 15
Date: Sun, 11 Jan 2026 09:13:50 +0000
Message-ID: <478931.rc2679369669@nixpkgs.nixlore.dev>
In-Reply-To: <478931.patch.c8ccb5ef7a96@nixpkgs.nixlore.dev>
References: <478931@nixpkgs.nixlore.dev> <478931.patch.c8ccb5ef7a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478931#discussion_r2679369669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openapi-tui/package.nix b/pkgs/by-name/op/openapi-tui/package.nix
> @@ -19,10 +20,15 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-911ARjYvTNqLVVUWxATbtiKXOC9AqalFvDvp/qAef1Q=";
>  
> +  # Do not vendor Oniguruma
> +  env.RUSTONIG_SYSTEM_LIBONIG = true;
>    env.OPENSSL_NO_VENDOR = true;

```suggestion
  env = {
    # Do not vendor Oniguruma
    RUSTONIG_SYSTEM_LIBONIG = true;
    OPENSSL_NO_VENDOR = true;
  };
```
