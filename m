From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/locate: remove bash wrapper from systemd
Date: Fri, 10 Jul 2026 21:25:35 +0000
Message-ID: <539609.rc3562081832@nixpkgs.nixlore.dev>
In-Reply-To: <539609.patch.cf0972207717@nixpkgs.nixlore.dev>
References: <539609@nixpkgs.nixlore.dev> <539609.patch.cf0972207717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539609#discussion_r3562081832
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -249,27 +250,37 @@ in
> [...]
> +            toFlags =
> +              x:
> +              lib.optionals (cfg.${x} != [ ]) [
> +                "--${lib.toLower x}"
> +                (lib.concatStringsSep " " cfg.${x})
> +              ];
> +            args = lib.concatLists (
> +              map toFlags [

nit:
```suggestion
            args = lib.concatMap toFlags [
```
