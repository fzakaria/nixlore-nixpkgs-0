From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2025.9.10 -> 2025.11.6
Date: Mon, 13 Oct 2025 16:30:03 +0000
Message-ID: <451589.rc2426811683@nixpkgs.nixlore.dev>
In-Reply-To: <451589.patch.79bb7abd7a42@nixpkgs.nixlore.dev>
References: <451589@nixpkgs.nixlore.dev> <451589.patch.79bb7abd7a42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451589#discussion_r2426811683
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
> @@ -60,7 +61,14 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  nativeCheckInputs = [
> +    cacert
> +    cmake
> +    rustPlatform.bindgenHook
> +  ];
> +
> +  # disable warnings as errors for aws-lc-sys in checkPhase
> +  NIX_CFLAGS_COMPILE = "-Wno-error";

```suggestion
  env.NIX_CFLAGS_COMPILE = "-Wno-error";
```
