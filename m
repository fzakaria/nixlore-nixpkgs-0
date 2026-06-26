From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart_0_16: configure `openssl` installation
Date: Fri, 26 Jun 2026 19:09:59 +0000
Message-ID: <535500.rc3483569646@nixpkgs.nixlore.dev>
In-Reply-To: <535500.patch.6e2c110f765c@nixpkgs.nixlore.dev>
References: <535500@nixpkgs.nixlore.dev> <535500.patch.6e2c110f765c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535500#discussion_r3483569646
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_0_16/package.nix b/pkgs/by-name/st/stalwart_0_16/package.nix
> @@ -64,7 +64,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    cargoHash = "sha256-HVS89Wtjb2nIdyygP8bPRbVhyMRnJlZDfoCQqiMdVe0=";
>  
>    env = {
> +    # https://docs.rs/openssl/latest/openssl/#manual
>      OPENSSL_NO_VENDOR = true;
> +    OPENSSL_DIR = "${lib.getDev openssl}";

```suggestion
    OPENSSL_DIR = lib.getDev openssl;
```

nit
