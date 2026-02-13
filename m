From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add settings autoGenerateKeys & autoEnrollKeys
Date: Fri, 13 Feb 2026 13:15:36 +0000
Message-ID: <486777.rc2804168008@nixpkgs.nixlore.dev>
In-Reply-To: <486777.patch.c3f0c3ec350c@nixpkgs.nixlore.dev>
References: <486777@nixpkgs.nixlore.dev> <486777.patch.c3f0c3ec350c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486777#discussion_r2804168008
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -485,5 +492,14 @@ in
>          DisableShimForSecureBoot = true;
>        };
>      })
> +    (lib.mkIf (cfg.enable && cfg.secureBoot.enable && cfg.secureBoot.autoEnrollKeys) {
> +      assertions = [
> +        {
> +          assertion = cfg.autoGenerateKeys;
> +          message = "This option is meaningless with autoGenerateKeys disabled";

```suggestion
          message = "autoEnrollKeys doesn't do anything without autoGenerateKeys.";
```
