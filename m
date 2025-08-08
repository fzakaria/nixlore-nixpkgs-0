From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.3.9 -> 1.4.2
Date: Fri, 08 Aug 2025 03:19:21 +0000
Message-ID: <431879.c3166436291@nixpkgs.nixlore.dev>
In-Reply-To: <431879@nixpkgs.nixlore.dev>
References: <431879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431879#issuecomment-3166436291
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it's hard to override this package easily. I had to do:
```nix
code-cursor = prev.code-cursor.overrideAttrs (old: {
  version = "1.4.2";
  src = pkgs.appimageTools.extract {
    pname = "code-cursor";
    version = "1.4.2";
    src = pkgs.fetchurl {
      url = "https://downloads.cursor.com/production/d01860bc5f5a36b62f8a77cd42578126270db343/linux/arm64/Cursor-1.4.2-aarch64.AppImage";
      sha256 = "sha256-JuEu+QVz6b0iEz711mQSZ1UyVqFeFk6knQEjZxGr3+g=";
    };
  };
  sourceRoot = "code-cursor-1.4.2-extracted/usr/share/cursor";
});
```
