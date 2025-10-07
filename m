From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rime-ice: input schema not displayed
Date: Tue, 07 Oct 2025 15:43:09 +0000
Message-ID: <449487.c3377496194@nixpkgs.nixlore.dev>
In-Reply-To: <449487@nixpkgs.nixlore.dev>
References: <449487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449487#issuecomment-3377496194
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I didn’t read the configuration snippet carefully. `rime-ice` can’t be used that way — it should be overridden onto `fcitx5-rime` first, then added to the addons.

like below
```
      addons = with pkgs; [
        (fcitx5-rime.override {
          rimeDataPkgs = with pkgs; [ rime-ice ];
        })
      ];
```
