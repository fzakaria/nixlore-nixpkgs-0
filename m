From: "TakodaS" <TakodaS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.plasma-bigscreen: init at unstable-2025-07-25
Date: Wed, 25 Feb 2026 12:35:14 +0000
Message-ID: <428353.c3958971791@nixpkgs.nixlore.dev>
In-Reply-To: <428353@nixpkgs.nixlore.dev>
References: <428353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428353#issuecomment-3958971791
X-GitHub-Login: TakodaS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to further modify the above with the following block to get it to work:

```nix
services = {
  desktopManager.plasma6.enable = true;
  displayManager.autoLogin = {
    enable = true;
    inherit user;
  };
  displayManager.sddm = {
    enable = true;
    theme = "breeze";
    wayland.enable = true;
    enableHidpi = true;
    settings = {
      Autologin = {
        Session = "plasma-bigscreen-wayland.desktop";
        User = user;
      };
    };
  };
  displayManager.sessionPackages = [
    plasma-bigscreen
  ];
};

```

now all we need is to package `plasma-remotecontroller`!
