From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: fix wasm --no-modules build failure
Date: Tue, 19 Aug 2025 16:23:14 +0000
Message-ID: <434890.rc2285756618@nixpkgs.nixlore.dev>
In-Reply-To: <434890.rc2284428598@nixpkgs.nixlore.dev>
References: <434890@nixpkgs.nixlore.dev> <434890.rc2284428598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434890#discussion_r2285756618
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -32,7 +33,7 @@
>    ],
>  }:
>  
> -rustPlatform.buildRustPackage (finalAttrs: {
> +rustPlatform.buildRustPackage (finalAttrs: rec {

Ok, then what about `finalAttrs.env.CLANG_MAJOR_VERSION` then? (Not sure it is better).
If you prefer keeping `rec`, then I would prefer moving it to `env`. Or:
```nix
env = lib.fix (self: {
  FOO = 1;
  BAR = self.FOO + 4;
});
```
