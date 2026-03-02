From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tuned-ppd: fails because of unknown profile
Date: Mon, 02 Mar 2026 22:51:02 +0000
Message-ID: <495361.c3987437424@nixpkgs.nixlore.dev>
In-Reply-To: <495361@nixpkgs.nixlore.dev>
References: <495361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495361#issuecomment-3987437424
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose it is because of these settings. When they are not enabled, it works:

```nix
services.tuned.ppdSettings = {
    profiles = {
        balanced = "balanced";
        performance = "throughput-performance";
        power-saver = "powersave";
    };
    battery = {
        balanced = "balanced-battery";
        performance = "performance-battery";
        powersave = "powersave-battery";
    };
    main = {
        default = "balanced";
        battery_detection = true;
    };
};
```
