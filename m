From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gonic: fix writeability of paths from config
Date: Fri, 21 Nov 2025 22:07:49 +0000
Message-ID: <463848.rc2551091278@nixpkgs.nixlore.dev>
In-Reply-To: <463848.patch.6cff5881e989@nixpkgs.nixlore.dev>
References: <463848@nixpkgs.nixlore.dev> <463848.patch.6cff5881e989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463848#discussion_r2551091278
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/gonic.nix b/nixos/modules/services/audio/gonic.nix
> @@ -62,7 +68,7 @@ in
>                n: v: !((n == "tls-cert" || n == "tls-key") && v == null)
>              ) cfg.settings;
>            in
> -          "${pkgs.gonic}/bin/gonic -config-path ${settingsFormat.generate "gonic" filteredSettings}";
> +          "${lib.getExe cfg.package} -config-path ${settingsFormat.generate "gonic" filteredSettings}";
>          DynamicUser = true;

```suggestion
```
