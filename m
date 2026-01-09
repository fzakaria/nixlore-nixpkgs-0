From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/ncps: Add support for S3, PostgreSQL and Redis
Date: Fri, 09 Jan 2026 08:21:14 +0000
Message-ID: <475423.rc2675272436@nixpkgs.nixlore.dev>
In-Reply-To: <475423.patch.5ab49ddaa444@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev> <475423.patch.5ab49ddaa444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423#discussion_r2675272436
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
> @@ -237,10 +474,19 @@ in
>  
>    config = lib.mkIf cfg.enable {
>      assertions = [
> +      {
> +        assertion = (cfg.cache.databaseURL != null) != (cfg.cache.databaseURLFile != null);

```suggestion
        assertion = lib.xor (cfg.cache.databaseURL != null) (cfg.cache.databaseURLFile != null);
```

I believe this is more readable honestly.
