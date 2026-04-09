From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: hangs on start, "GBM is not supported with the current configuration. Fallback to Vulkan rendering in Chromium."
Date: Thu, 09 Apr 2026 22:26:54 +0000
Message-ID: <508375.c4218069130@nixpkgs.nixlore.dev>
In-Reply-To: <508375@nixpkgs.nixlore.dev>
References: <508375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508375#issuecomment-4218069130
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until this gets fixed, I'm doing this in my system configuration to install the AppImage version quick and dirty.

```NIX
{ pkgs, ... }:

let
  nextcloud-version = "33.0.2";
  nextcloud-appimage = pkgs.fetchurl {
    url = "https://github.com/nextcloud-releases/desktop/releases/download/v${nextcloud-version}/Nextcloud-${nextcloud-version}-x86_64.AppImage";
    hash = "sha256-tNRvE9mLV8EOaWKnL03jFN9sL8Vpxgcx/li39SOIXdU=";
  };
  nextcloud-raw = with pkgs; writeShellApplication {
    name = "nextcloud";
    runtimeInputs = [ appimage-run ];
    text = "appimage-run ${nextcloud-appimage} \"$@\"";
  };
in
{
  home.packages = [ nextcloud-raw ];
}
```
