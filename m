From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plymouth: refresh
Date: Wed, 22 Oct 2025 16:05:39 +0000
Message-ID: <454358.rc2452606433@nixpkgs.nixlore.dev>
In-Reply-To: <454358.patch.6e1fb5d6b26c@nixpkgs.nixlore.dev>
References: <454358@nixpkgs.nixlore.dev> <454358.patch.6e1fb5d6b26c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454358#discussion_r2452606433
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -85,7 +92,7 @@ let
>    preStartQuitFixup = {
>      serviceConfig.ExecStartPre = [
>        ""
> -      "${plymouth}/bin/plymouth quit --wait"
> +      "${cfg.package}/bin/plymouth quit --wait"

```suggestion
      "${lib.getExe cfg.package} quit --wait"
```
