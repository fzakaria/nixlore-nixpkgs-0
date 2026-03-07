From: "Dewm-Bot" <Dewm-Bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tuned-ppd: fails because of unknown profile
Date: Sat, 07 Mar 2026 06:13:15 +0000
Message-ID: <495361.c4015700697@nixpkgs.nixlore.dev>
In-Reply-To: <495361@nixpkgs.nixlore.dev>
References: <495361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495361#issuecomment-4015700697
X-GitHub-Login: Dewm-Bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to change powersave to power-saver in the battery section...
This config here works for me, I have the bazzite tuned profiles placed in /etc/tuned as per this config.

```nix
    services.tlp.enable = false;

    services.tuned.enable = true;
    services.tuned.settings.daemon = true;
    services.tuned.ppdSupport = true;
    services.tuned.settings.profile_dirs = "/etc/tuned/";
    services.tuned.ppdSettings = {
        profiles = {
            balanced = "balanced-bazzite";
            performance = "throughput-performance-bazzite";
            power-saver = "powersave-bazzite";
        };
        battery = {
            balanced = "balanced-battery-bazzite";
            performance = "balanced-bazzite";
            power-saver = "powersave-battery-bazzite";
        };
        main = {
            default = "balanced";
            battery_detection = true;
        };
    };
```
