From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliprelay: init at 0.7.2
Date: Mon, 29 Jun 2026 10:28:42 +0000
Message-ID: <508723.rc3490997842@nixpkgs.nixlore.dev>
In-Reply-To: <508723.patch.5ebd18cb2953@nixpkgs.nixlore.dev>
References: <508723@nixpkgs.nixlore.dev> <508723.patch.5ebd18cb2953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508723#discussion_r3490997842
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliprelay/package.nix b/pkgs/by-name/cl/cliprelay/package.nix

1. `fetchurl` seems to use `mac/v${finalAttrs.version}`, so this value of `version` doesn't resolve to a correct URL.
2. [`v0.7.2`](https://github.com/geekflyer/cliprelay/releases/tag/mac%2Fv0.7.2) with macOS-specific fixes was released. 

```suggestion
  version = "0.7.2";

  src = fetchurl {
    url = "https://github.com/geekflyer/cliprelay/releases/download/mac%2Fv${finalAttrs.version}/ClipRelay-${finalAttrs.version}.dmg";
    hash = "sha256-BMSYGngSou0ncl+jV2V+y/eCS7W2NV/PQOZ8qaGOCy4=";
  };
```
