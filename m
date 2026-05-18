From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/reframe: add to module-list.nix, switch to freeformType
Date: Mon, 18 May 2026 17:35:48 +0000
Message-ID: <521128.rc3260840236@nixpkgs.nixlore.dev>
In-Reply-To: <521128.patch.1a120813362a@nixpkgs.nixlore.dev>
References: <521128@nixpkgs.nixlore.dev> <521128.patch.1a120813362a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521128#discussion_r3260840236
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/reframe.nix b/nixos/modules/services/networking/reframe.nix
> @@ -15,151 +15,40 @@ in
>      configs = lib.mkOption {
>        type = lib.types.attrsOf (
>          lib.types.submodule {
> -          options = {
> +          freeformType = settingsFormat.type;
> +        }
> +      );

this is more like what you want i belive

```nix
type = lib.types.submodule {
  freeformType = settingsFormat.type;
};
```
