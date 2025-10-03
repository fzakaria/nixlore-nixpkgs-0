From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncps: add support to the --netrc-file flag
Date: Fri, 03 Oct 2025 03:04:48 +0000
Message-ID: <445875.rc2400649083@nixpkgs.nixlore.dev>
In-Reply-To: <445875.patch.09f91985f60e@nixpkgs.nixlore.dev>
References: <445875@nixpkgs.nixlore.dev> <445875.patch.09f91985f60e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445875#discussion_r2400649083
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
> @@ -50,6 +50,7 @@ let
>      ++ (lib.optional (cfg.cache.secretKeyPath != null) "--cache-secret-key-path='%d/secretKey'")
>      ++ (lib.forEach cfg.upstream.caches (url: "--upstream-cache='${url}'"))
>      ++ (lib.forEach cfg.upstream.publicKeys (pk: "--upstream-public-key='${pk}'"))
> +    ++ (lib.optional (cfg.netrcFile != null) "--netrc-file ${cfg.netrcFile}")

```suggestion
    ++ (lib.optional (cfg.netrcFile != null) "--netrc-file='${cfg.netrcFile}'")
```

Just to stay consistent with other flags above, and it also would support a space in the file name.
