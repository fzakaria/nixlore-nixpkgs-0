From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mixxx: crashes when opened
Date: Thu, 10 Sep 2026 10:06:46 +0000
Message-ID: <549635.c5616848936@nixpkgs.nixlore.dev>
In-Reply-To: <549635@nixpkgs.nixlore.dev>
References: <549635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549635#issuecomment-5616848936
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just remembered that I had encountered this.

This works for me:

```nix
mixxx = pkgs.mixxx.overrideAttrs (old: {
        qtWrapperArgs =
          (old.qtWrapperArgs or [])
          ++ [
            "--prefix"
            "XDG_DATA_DIRS"
            ":"
            "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
          ];
      });
```
