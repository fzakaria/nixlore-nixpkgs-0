From: "dcunited001" <dcunited001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fcitx5
Date: Fri, 24 Oct 2025 07:57:17 +0000
Message-ID: <454887.c3441648052@nixpkgs.nixlore.dev>
In-Reply-To: <454887@nixpkgs.nixlore.dev>
References: <454887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454887#issuecomment-3441648052
X-GitHub-Login: dcunited001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `pkgs.fcitx5-gtk` fixed the issue for me.... i also had to not add `pkgs.fcitx5-configtool` to `1i18n.inputmethod.fcitx5.addons` since i later discovered that it's not really an addon

i add `pkgs.fcitx5-configtool` elsewhere. fcitx5 builds with qt by default from within the module defining the addons functionality.

```nix
{pkgs,...}:{
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
  };
  
  i18n.inputMethod.fcitx5 = {
    waylandFrontend = true;
    addons = [
      pkgs.fcitx5-mozc
      # pkgs.fcitx5-nord
    ];
  };
  # ...
}
```
