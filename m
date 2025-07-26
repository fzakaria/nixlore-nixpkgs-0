From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunsetr: init at 0.6.1
Date: Sat, 26 Jul 2025 14:58:34 +0000
Message-ID: <428580.rc2233025481@nixpkgs.nixlore.dev>
In-Reply-To: <428580.patch.1eb0e955b5fa@nixpkgs.nixlore.dev>
References: <428580@nixpkgs.nixlore.dev> <428580.patch.1eb0e955b5fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428580#discussion_r2233025481
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunsetr/package.nix b/pkgs/by-name/su/sunsetr/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  cargoLock.lockFile = ./Cargo.lock;
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +

Ight, there's one naughty test that sometimes fails to pass:
```suggestion

  checkFlags = [
    "--skip=config::tests::test_geo_toml_exists_before_config_creation"
  ];

```
