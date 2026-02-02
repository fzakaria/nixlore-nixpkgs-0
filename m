From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gg-jj:_0.29.0_=E2=86=92_0.37.2?=
Date: Mon, 02 Feb 2026 21:18:09 +0000
Message-ID: <486321.rc2756150969@nixpkgs.nixlore.dev>
In-Reply-To: <486321.patch.911ddc68e427@nixpkgs.nixlore.dev>
References: <486321@nixpkgs.nixlore.dev> <486321.patch.911ddc68e427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486321#discussion_r2756150969
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gg/gg-jj/package.nix b/pkgs/by-name/gg/gg-jj/package.nix
> @@ -64,6 +56,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
> +  # Failing tests: Could not execute the git process, found in the OS path 'git'
> +  nativeCheckInputs = [ git ];
> +  # On Darwin : web::tests::integration_test : Attempted to create a NULL object.
> +  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
> +    "--skip"
> +    "integration_test"
> +  ];

```suggestion
  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
    # Attempted to create a NULL object.
    "--skip=web::tests::integration_test"
  ];
```
