From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: init at 3.6.2
Date: Mon, 17 Aug 2026 11:14:23 +0000
Message-ID: <538226.rc3795853775@nixpkgs.nixlore.dev>
In-Reply-To: <538226.patch.4e6076943313@nixpkgs.nixlore.dev>
References: <538226@nixpkgs.nixlore.dev> <538226.patch.4e6076943313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538226#discussion_r3795853775
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +    cargoDeps = rustPlatform.fetchCargoVendor {
> +      inherit (finalAttrs) src;
> +      sourceRoot = "${finalAttrs.src.name}/src/instrumentation/loopback";
> +      hash = "sha256-8XGEBVYgNYEgkfR67m5pKxCEovSAhctAWoB87Y5JAuM=";
> +    };
> +
> +    postUnpack = ''
> +      cp ${finalAttrs.src.name}/src/instrumentation/loopback/Cargo.lock ./source/Cargo.lock

You should be able to use `cargoRoot` instead, so you don't have to do this weird dance.
