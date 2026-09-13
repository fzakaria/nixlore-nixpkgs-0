From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wireless: hardened wpa_supplicant fails permanently when /dev/rfkill does not exist yet at start
Date: Sun, 13 Sep 2026 08:00:01 +0000
Message-ID: <562647.c5652089379@nixpkgs.nixlore.dev>
In-Reply-To: <562647@nixpkgs.nixlore.dev>
References: <562647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562647#issuecomment-5652089379
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never seen this failure. Does adding a dependency like this work for you?
```
systemd.services.wpa_supplicant.after = [ "dev-rfkill.device" ];
systemd.services.wpa_supplicant.requires = [ "dev-rfkill.device" ];
```
