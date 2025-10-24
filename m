From: "CuSO4Deposit" <CuSO4Deposit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fcitx5
Date: Fri, 24 Oct 2025 10:37:23 +0000
Message-ID: <454887.c3442438952@nixpkgs.nixlore.dev>
In-Reply-To: <454887@nixpkgs.nixlore.dev>
References: <454887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454887#issuecomment-3442438952
X-GitHub-Login: CuSO4Deposit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removing `pkgs.fcitx5-gtk` fixed the issue for me.... i also had to not add `pkgs.fcitx5-configtool` to `1i18n.inputmethod.fcitx5.addons` since i later discovered that it's not really an addon

@dcunited001 Removing `pkgs.fcitx5-gtk` **did not** fix the issue for me. Furthermore, I removed all addons and the same build error still occurred.

```nix
  i18n.inputMethod = {
    enable = true;
    # fcitx5.addons = with pkgs; [];
    type = "fcitx5";
    fcitx5.waylandFrontend = true;
  };

```
