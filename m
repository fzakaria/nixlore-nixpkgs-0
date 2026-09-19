From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciphey: init at 0.12.1
Date: Sat, 19 Sep 2026 17:57:49 +0000
Message-ID: <564949.rc4054121905@nixpkgs.nixlore.dev>
In-Reply-To: <564949.patch.9af2f8eaadcb@nixpkgs.nixlore.dev>
References: <564949@nixpkgs.nixlore.dev> <564949.patch.9af2f8eaadcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564949#discussion_r4054121905
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/ciphey/package.nix b/pkgs/by-name/ci/ciphey/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "bee-san";
> +    repo = "Ciphey";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-jaI++uyAHXbx/o0qqbrDtVQbYjffecfKXAb4NCSXIRU=";
> +  };
> +
> +  cargoHash = "sha256-Kn2lHsw4SGV8kE6AxjryL+To9OMq5loUE7GCndVbyWI=";

```suggestion
  # cargo-nextest is only used as the upstream test runner. It is not needed
  # by the test suite itself, and its nextest-runner dependency pulls in usdt,
  # which fails to build on Darwin.
  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
    substituteInPlace Cargo.toml \
      --replace-fail 'cargo-nextest = "0.9.117"' ""
  '';
  cargoHash = "sha256-Kn2lHsw4SGV8kE6AxjryL+To9OMq5loUE7GCndVbyWI=";
```
