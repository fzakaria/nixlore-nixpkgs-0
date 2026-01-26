From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/console:_Unable_to_type_=E2=82=AC_in_TTY?=
Date: Mon, 26 Jan 2026 23:27:13 +0000
Message-ID: <484191.c3802246734@nixpkgs.nixlore.dev>
In-Reply-To: <484191@nixpkgs.nixlore.dev>
References: <484191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484191#issuecomment-3802246734
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> +  console.useXkbConfig = true;
> +  services.xserver.xkb.layout = "de";

It doesn't really make your system depend on any xorg library. I think you should verify that via [`nix-tree`](https://github.com/utdemir/nix-tree). The layout for the console, with these two settings set is simply being read from the `services.xserver.xkb.layout` setting. I agree that the options naming is not ideal for your case - the `services.xserver.xkb` module should be given a neutral name. See work by @SuperSandro2000:

- https://github.com/NixOS/nixpkgs/pull/308475
