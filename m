From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/immich: add immich-admin wrapper
Date: Sun, 22 Mar 2026 18:15:10 +0000
Message-ID: <451949.rc2971869110@nixpkgs.nixlore.dev>
In-Reply-To: <451949.patch.5ff5041111ed@nixpkgs.nixlore.dev>
References: <451949@nixpkgs.nixlore.dev> <451949.patch.5ff5041111ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451949#discussion_r2971869110
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -59,6 +88,12 @@ in
>      enable = mkEnableOption "Immich";
>      package = lib.mkPackageOption pkgs "immich" { };
>  
> +    enableAdminWrapper =
> +      mkEnableOption "Whether to expose a wrapper around immich-admin in the system path that mimics the execution environment of the systemd service."

```suggestion
      mkEnableOption "exposing a wrapper around immich-admin in the system path that mimics the execution environment of the systemd service"
```

`mkEnableOption` sets the option description to `Whether to enable ${name}.`, so this doesn't make sense as is.

Or perhaps we should even drop the word "exposing" and just have "Whether to enable a wrapper [...]"
