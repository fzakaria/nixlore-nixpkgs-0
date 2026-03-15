From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {nixos/,}kvrocks: init at 2.15.0
Date: Sun, 15 Mar 2026 14:59:36 +0000
Message-ID: <494568.rc2936858892@nixpkgs.nixlore.dev>
In-Reply-To: <494568.patch.04c03c79edbb@nixpkgs.nixlore.dev>
References: <494568@nixpkgs.nixlore.dev> <494568.patch.04c03c79edbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494568#discussion_r2936858892
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/kvrocks.nix b/nixos/modules/services/databases/kvrocks.nix
> @@ -0,0 +1,154 @@
> [...]
> +
> +let
> +  cfg = config.services.kvrocks;
> +
> +  format = pkgs.formats.keyValue {
> +    mkKeyValue =
> +      let
> +        mkValueString = v: if lib.isBool v then if v then "yes" else "no" else toString v;

```suggestion
        mkValueString = v: if lib.isBool v then lib.boolToYesNo v else toString v;
```
