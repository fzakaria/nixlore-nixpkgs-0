From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okapi-ed: init at 0.4.1
Date: Mon, 13 Apr 2026 13:54:31 +0000
Message-ID: <505206.rc3073456370@nixpkgs.nixlore.dev>
In-Reply-To: <505206.patch.24db1431ef2d@nixpkgs.nixlore.dev>
References: <505206@nixpkgs.nixlore.dev> <505206.patch.24db1431ef2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505206#discussion_r3073456370
X-GitHub-Login: drupol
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

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "okapi";
  version = "0.4.1";

  src = fetchFromGitHub {
    owner = "nk9";
    repo = "okapi";
    tag = "v${finalAttrs.version}";
    hash = "sha256-Xnckb3CMB8lE1oaEbmy8etRGJB5BuSoHts0phXm48uM";
  };
```
