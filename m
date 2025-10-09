From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: migrate to rfc42-style settings
Date: Thu, 09 Oct 2025 04:15:53 +0000
Message-ID: <448955.rc2415524328@nixpkgs.nixlore.dev>
In-Reply-To: <448955.patch.acbeb604ce82@nixpkgs.nixlore.dev>
References: <448955@nixpkgs.nixlore.dev> <448955.patch.acbeb604ce82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448955#discussion_r2415524328
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
> @@ -6,35 +6,44 @@
> [...]
>  let
>    cfg = config.services.sssd;
> +  settingsFormat = pkgs.formats.ini { };
>  
>    dataDir = "/var/lib/sssd";
>    settingsFile = "${dataDir}/sssd.conf";
> -  settingsFileUnsubstituted = pkgs.writeText "${dataDir}/sssd-unsubstituted.conf" cfg.config;
> +  settingsFileUnsubstituted = settingsFormat.generate "sssd-unsubstituted.conf" cfg.settings;

If it's going to be using python-like bools everywhere anyway, would it be better to just convert normal bools as such by default?

```suggestion
  settingsFileUnsubstituted = let
    pyBool = x: if x then "True" else "False";
    finalSettings = lib.mapAttrs (_: lib.mapAttrs (_: v: if lib.isBool v then pyBool v else v)) cfg.settings;
  in settingsFormat.generate "sssd-unsubstituted.conf" finalSettings;
```

Then `pyBool` could be dropped from `ipa.nix` (and anywhere else) in favor of just setting `true` and `false`.
