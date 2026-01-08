From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager: 10-second delay for wifi after wake
Date: Thu, 08 Jan 2026 15:52:06 +0000
Message-ID: <476906.c3724496659@nixpkgs.nixlore.dev>
In-Reply-To: <476906@nixpkgs.nixlore.dev>
References: <476906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476906#issuecomment-3724496659
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if the delay you see is just due to this:
```
    # Restart wpa_supplicant after resuming from sleep
    powerManagement.resumeCommands = concatStringsSep "\n" (
      optional (cfg.interfaces == [ ]) "${systemctl} try-restart wpa_supplicant"
      ++ map (i: "${systemctl} try-restart wpa_supplicant-${i}") cfg.interfaces
    );
```

This may be unnecessary when wpa_supplicant is managed by NetworkManager.
