From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Wed, 13 May 2026 21:21:28 +0000
Message-ID: <519655.rc3237523603@nixpkgs.nixlore.dev>
In-Reply-To: <519655.patch.a60a97b67477@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev> <519655.patch.a60a97b67477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#discussion_r3237523603
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
> @@ -43,6 +57,43 @@ in
> [...]
> +        type = lib.types.submodule {
> +          freeformType = settingsFormat.type;
> +          options = {
> +            analytics.enabled = lib.mkOption {
> +              type = lib.types.bool;
> +              default = false;
> +              description = "Whether to send anonymous usage statistics to Bazarr's developers.";
> +            };

```suggestion
            analytics.enabled = lib.mkEnableOption "sending anonymous usage statistics to Bazarr's developers";
```

(description becomes `description = "Whether to enable ${name}.";`)
