From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pdf-oxide: init at 0.3.32
Date: Sat, 18 Apr 2026 17:55:33 +0000
Message-ID: <510999.rc3105586240@nixpkgs.nixlore.dev>
In-Reply-To: <510999.patch.dbec80b58442@nixpkgs.nixlore.dev>
References: <510999@nixpkgs.nixlore.dev> <510999.patch.dbec80b58442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510999#discussion_r3105586240
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdf-oxide/default.nix b/pkgs/development/python-modules/pdf-oxide/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    repo = "pdf_oxide";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-V+rbPTiRX7UUstNjKRUU7GyAiV3dTFWTg8Kjpdxz5kA=";
> +  };
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = "${finalAttrs.src}/Cargo.lock";
> +  };

anyway, use `fetchCargoVendor` instead, because your current solution uses import from derivation, which is forbidden in Nixpkgs
```suggestion
  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs) pname version src;
    hash = "";
  };
```
(generate the hash yourself)
