From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geode-cli: init at 3.9.0
Date: Mon, 08 Dec 2025 18:24:26 +0000
Message-ID: <467688.rc2599673295@nixpkgs.nixlore.dev>
In-Reply-To: <467688.patch.544eec70d500@nixpkgs.nixlore.dev>
References: <467688@nixpkgs.nixlore.dev> <467688.patch.544eec70d500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467688#discussion_r2599673295
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geode-cli/package.nix b/pkgs/by-name/ge/geode-cli/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ];
> +
> +  # nushell completions are awaiting https://github.com/geode-sdk/cli/pull/127
> +  postFixup = ''

```suggestion
  postFixup = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
```
I don't know much about supporting cross compiles via `stdenv.hostPlatform.emulator`, but AFAICT this check should be added. I'd also probably move the `geode` definition from the top-level `let` here, but that's just a preference.
