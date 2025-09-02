From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] muon: 0.4.0 -> 0.5.0, unbreak on darwin, enable tests
Date: Tue, 02 Sep 2025 15:24:30 +0000
Message-ID: <435249.rc2316430905@nixpkgs.nixlore.dev>
In-Reply-To: <435249.rc2314176499@nixpkgs.nixlore.dev>
References: <435249@nixpkgs.nixlore.dev> <435249.rc2314176499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435249#discussion_r2316430905
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
> @@ -139,15 +116,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      name = "meson-tests";
> +      repo = "meson-tests";
> +      owner = "muon-build";
> +      rev = "db92588773a24f67cda2f331b945825ca3a63fa7";
> +      hash = "sha256-z4Fc1lr/m2MwIwhXJwoFWpzeNg+udzMxuw5Q/zVvpSM=";
> +    };
> +  };
> +  passthru.updateScript = callPackage ./update.nix { };

I gave overriding a go, and you're right that you'd need `__intentionallyOverridingVersion = true`, but I guess the upside is that it also allows overriding of just a single source. This works, for example:
```nix
pkgs.muonStandalone.overrideAttrs (finalAttrs: prevAttrs: {
  version = lib.substring 0 7 finalAttrs.passthru.srcs.muon-src.rev;
  __intentionallyOverridingVersion = true;

  # just because I'm updating src without updating tests
  doCheck = false;

  passthru.srcs = prevAttrs.passthru.srcs // {
    muon-src = pkgs.fetchFromGitHub {
      name = "muon-src";
      owner = "muon-build";
      repo = "muon";
      rev = "ab984b3c1de9658569f8bf234d71862690140e88";
      hash = "sha256-/DXfmeSENn+dbMnSG7WS9IEaIlPKDGaITEHzyq38P94=";
    };
  };
})
```
