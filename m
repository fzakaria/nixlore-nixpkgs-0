From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimage-run: add missing dependency libxshmfence
Date: Thu, 12 Feb 2026 12:05:15 +0000
Message-ID: <476643.c3890556086@nixpkgs.nixlore.dev>
In-Reply-To: <476643@nixpkgs.nixlore.dev>
References: <476643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476643#issuecomment-3890556086
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need to run an AppImage that requires this dependency and don't want to rebuild, you could override appimage-run right in nix-shell:

```
nix-shell -p "appimage-run.override {extraPkgs = pkgs: [ pkgs.xorg.libxshmfence ];}"
```
