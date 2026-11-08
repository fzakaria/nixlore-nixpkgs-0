From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] criterion: 2.4.3 -> 2.5.0; boxfort: 0.1.5 -> 0.1.9
Date: Sun, 08 Nov 2026 18:54:13 +0000
Message-ID: <575983.rc4507373854@nixpkgs.nixlore.dev>
In-Reply-To: <575983.patch.41bb0fe3ce92@nixpkgs.nixlore.dev>
References: <575983@nixpkgs.nixlore.dev> <575983.patch.41bb0fe3ce92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575983#discussion_r4507373854
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/criterion/package.nix b/pkgs/by-name/cr/criterion/package.nix
> @@ -93,19 +95,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      version = "v${finalAttrs.version}";
> +  passthru.tests = {
> +    pkg-config = testers.hasPkgConfigModules {
> +      package = finalAttrs.finalPackage;
>      };
> +    version =
> +      let
> +        tester = callPackage ./tests/001-version.nix { };

perhaps

```suggestion
        tester = callPackage ./tests/001-version.nix { criterion = finalAttrs.finalPackage; };
```
