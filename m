From: "kawayww" <kawayww@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tola: 0.8.1 -> 0.8.3
Date: Thu, 03 Dec 2026 14:43:47 +0000
Message-ID: <594681.rc4786387392@nixpkgs.nixlore.dev>
In-Reply-To: <594681.rc4730224639@nixpkgs.nixlore.dev>
References: <594681@nixpkgs.nixlore.dev> <594681.rc4730224639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594681#discussion_r4786387392
X-GitHub-Login: kawayww
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tola/package.nix b/pkgs/by-name/to/tola/package.nix
> @@ -26,24 +29,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  # require it if we are not on the Darwin platform.
> +  checkFeatures = lib.optional (!stdenv.hostPlatform.isDarwin) "fsevents-tests";
> +
> +  # Skip tests that require network access.
> +  checkFlags = [
> +    "--skip=icon::tests::remote_collection_lock_and_invalidate"
> +    "--skip=resources::tests::resources_drop_inside_async_host"
>    ];

@jthulhu `reqwest` with `rustls-platform-verifier` fails on Linux without CA certs. Adding `cacert` fixes it, so we can drop `checkFlags`.

Try the following:

```nix
{
  lib,
  stdenv,
  rustPlatform,
  fetchFromGitHub,
  cmake,
  pkg-config,
  aws-lc,
  libgit2,
  sqlite,
  cacert,
}:
```

```nix
  # Tests bind localhost TCP listeners on macOS.
  __darwinAllowLocalNetworking = true;

  # In the Darwin sandbox, FSEvents is not available.  Therefore, we only turn on tests that
  # require it if we are not on the Darwin platform.
  checkFeatures = lib.optional (!stdenv.hostPlatform.isDarwin) "fsevents-tests";

  # reqwest needs a CA bundle on Linux even for localhost tests.
  nativeCheckInputs = [ cacert ];

  cargoTestFlags = [ "--workspace" ];
```
