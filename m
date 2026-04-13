From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okapi-ed: init at 0.4.1
Date: Mon, 13 Apr 2026 13:57:38 +0000
Message-ID: <505206.rc3073475070@nixpkgs.nixlore.dev>
In-Reply-To: <505206.patch.24db1431ef2d@nixpkgs.nixlore.dev>
References: <505206@nixpkgs.nixlore.dev> <505206.patch.24db1431ef2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505206#discussion_r3073475070
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/okapi-ed/package.nix b/pkgs/by-name/ok/okapi-ed/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-Xnckb3CMB8lE1oaEbmy8etRGJB5BuSoHts0phXm48uM";
> +  };
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "okapi";
> +
> +  inherit src version;

Please remove the definitions for `src` and `version` from the let-in block and move them inside the derivation block. I'm guessing you did this to use `version` in the `rev` of the source. Instead, you can use `finalAttrs` like so:

```
rustPlatform.buildRustPackage (finalAttrs: {
  version = "...";
  src = fetchFromGitHub {
    # ...
    rev = "v${finalAttrs.version}";
  };
  # ...
})
```
