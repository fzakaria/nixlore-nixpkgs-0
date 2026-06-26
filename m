From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: forward features into passthru
Date: Fri, 26 Jun 2026 20:31:45 +0000
Message-ID: <535309.c4813215194@nixpkgs.nixlore.dev>
In-Reply-To: <535309@nixpkgs.nixlore.dev>
References: <535309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535309#issuecomment-4813215194
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this caused a possibly unintended breaking change in `pkgs.linuxManualConfig` by changed default values.

I got [this assertion failure](https://github.com/NixOS/nixpkgs/blob/c68fccff48a2b73033e5ffb5025c2bf7571f2157/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix#L554-L557) on a nixosConfiguration which uses a manually configured kernel.

```
{
  linuxManualConfig,
  linux_latest,
  system,
  ...
}:
linuxManualConfig rec {
  inherit (linux_latest) version src;

  configfile = ./config.aarch64;
  allowImportFromDerivation = builtins.elem system extraMeta.platforms;

  extraMeta = {
    platforms = [ "aarch64-linux" ];
  };
}

```
