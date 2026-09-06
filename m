From: "uuxyz" <uuxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dora-ssr: init at 1.9.2
Date: Sun, 06 Sep 2026 14:59:35 +0000
Message-ID: <559941.rc3944342738@nixpkgs.nixlore.dev>
In-Reply-To: <559941.rc3943724547@nixpkgs.nixlore.dev>
References: <559941@nixpkgs.nixlore.dev> <559941.rc3943724547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559941#discussion_r3944342738
X-GitHub-Login: uuxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dora-ssr/package.nix b/pkgs/by-name/do/dora-ssr/package.nix
> @@ -0,0 +1,219 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "IppClub";
> +    repo = "Dora-SSR";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-b9M/OZmDeEOpMdJWSLwmk1bO1fhHYy/5ypKf/Jxb4YQ=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {

I checked the current [Nixpkgs Rust documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#compiling-non-rust-packages-that-include-rust-code).

This package uses `stdenv.mkDerivation` and includes a Rust subproject as part of a mixed CMake/xmake/Go/Rust build, so I followed the documented `fetchCargoVendor` + `cargoSetupHook` pattern.

The documentation specifically notes that when the crate is outside the source root, `cargoRoot` also needs to be passed to `fetchCargoVendor`. The current code follows that pattern:

```nix
cargoDeps = rustPlatform.fetchCargoVendor {
  inherit (finalAttrs) src cargoRoot;
  hash = "...";
};
```

`cargoHash` is the higher-level attribute used by `buildRustPackage`; `cargoDepsHash` does not apply to this direct `fetchCargoVendor` setup.

Unless I am overlooking another helper you had in mind, I think the current form is appropriate here.
