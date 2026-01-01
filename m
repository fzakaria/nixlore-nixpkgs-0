From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superseedr: init at 0.9.29
Date: Thu, 01 Jan 2026 09:51:26 +0000
Message-ID: <475721.rc2656229916@nixpkgs.nixlore.dev>
In-Reply-To: <475721.patch.3c4ed1da4dd4@nixpkgs.nixlore.dev>
References: <475721@nixpkgs.nixlore.dev> <475721.patch.3c4ed1da4dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475721#discussion_r2656229916
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/superseedr/package.nix b/pkgs/by-name/su/superseedr/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-EszIDtwteskQrD3GBmGsGBnmO+UGE7DSpER7CSSdR2U=";
> +  };
> +  cargoHash = "sha256-HfO+cbrM+WpZDTHB/W92U8EO0yswK4q02SuB3rTZJL4=";
> +
> +  buildInputs = [ openssl ];
> +  nativeBuildInputs = [ pkg-config ];
> +

```suggestion

  # Skip tests accessing network stack
  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
    "--skip=networking::protocol::tests"
    "--skip=torrent_manager::manager::resource_tests::test_cpu_hashing_is_non_blocking"
  ];

```
