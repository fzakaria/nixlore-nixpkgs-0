From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openocd-rp2040: move override to pkgs/by-name
Date: Sun, 14 Jun 2026 09:27:15 +0000
Message-ID: <531379.c4701328731@nixpkgs.nixlore.dev>
In-Reply-To: <531379@nixpkgs.nixlore.dev>
References: <531379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531379#issuecomment-4701328731
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should switch to tagged releases? 

https://github.com/raspberrypi/openocd/releases/tag/sdk-2.2.0

So i'd suggest this:

``` nix
{
  openocd,
  autoreconfHook,
  lib,
  fetchFromGitHub,
}:

openocd.overrideAttrs (
  finalAttrs: old: {
    pname = "openocd-rp2040";
    version = "2.2.0";
    src = fetchFromGitHub {
      owner = "raspberrypi";
      repo = "openocd";
      tag = "sdk-${finalAttrs.version}";
      hash = "sha256-ZfbZVFVncHa1MvNJb4jbnU66vnlwVLBaOXPdgLqAneM=";
      # openocd disables the vendored libraries that use submodules and replaces them with nix versions.
      # this works out as one of the submodule sources seems to be flakey.
      fetchSubmodules = false;
    };
    nativeBuildInputs = old.nativeBuildInputs ++ [
      autoreconfHook
    ];
    meta = openocd.meta // {
      description = "Raspberry Pi's downstream fork of OpenOCD for use with Pico-series devices";
      homepage = "https://github.com/raspberrypi/openocd";
      maintainers = with lib.maintainers; [
        aiyion
      ];
    };
  }
)
```
