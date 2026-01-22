From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.picom: use libconfig to generate the config
Date: Thu, 22 Jan 2026 10:03:17 +0000
Message-ID: <480156.r3691617020@nixpkgs.nixlore.dev>
In-Reply-To: <480156@nixpkgs.nixlore.dev>
References: <480156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480156#pullrequestreview-3691617020
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been using picom for a long time (last time it wasn't even called picom), but it seems to be working fine. I backported your change to 25.11 and tested on my machine with this
```nix
services.picom = {
  enable = true;
  fade = true;
  fadeDelta = 2;
  shadow = true;
  vSync = "drm";
  backend = "glx";
  settings.blur =
    { method = "gaussian";
      size = 10;
      deviation = 5.0;
    };
};
```
