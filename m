From: "justanoobcoder" <justanoobcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crx3rs: init at 0.2.1
Date: Sun, 20 Sep 2026 07:03:19 +0000
Message-ID: <564837.rc4056363862@nixpkgs.nixlore.dev>
In-Reply-To: <564837.rc4055276992@nixpkgs.nixlore.dev>
References: <564837@nixpkgs.nixlore.dev> <564837.rc4055276992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564837#discussion_r4056363862
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crx3rs/package.nix b/pkgs/by-name/cr/crx3rs/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-e+sVyE2O1iYDOgN/vJfH2gwLE87T3E0TF7RdeCTLHhg=";
> +
> +  env.PROTOC = lib.getExe' protobuf "protoc";
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version-regex=v([\\d.]+)" ];

you actually can run `nix-update` to test if the package can be automatically updated by the bot or not. create a `default.nix` file like this beside `package.nix`:
```
{
  pkgs ? import <nixpkgs> { },
}:
{
  crx3rs = pkgs.callPackage ./package.nix { };
}
```
then run `nix-update crx3rs --version=0.2.1`, you can change the version to newer or older version. if the command run without error and the hashes in `package.nix` get updated, then you're good.
