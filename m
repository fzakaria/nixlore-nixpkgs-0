From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/affine-server: init
Date: Mon, 19 Oct 2026 19:47:44 +0000
Message-ID: <573013.rc4318119668@nixpkgs.nixlore.dev>
In-Reply-To: <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev> <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013#discussion_r4318119668
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/affine-server.nix b/nixos/modules/services/web-apps/affine-server.nix
> @@ -0,0 +1,484 @@
> [...]
> +                                type = lib.types.submodule {
> +                                  freeformType = jsonFormat.type;
> +                                  options = {
> +                                    path = lib.mkOption {
> +                                      type = lib.types.nullOr lib.types.str;
> +                                      description = "Path to the storage";
> +                                      default =
> +                                        if (cfg.settings.storages.avatar.storage.provider == "fs") then "${cfg.dataDir}/storage" else null;

```suggestion
                                        if (cfg.settings.storages.avatar.storage.provider == "fs") then "${stateDir}/storage" else null;
```
