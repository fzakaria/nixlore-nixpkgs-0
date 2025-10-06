From: "martinfarnan" <martinfarnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoscope: 7.1.46-1r4685 -> 7.2.6.7136
Date: Mon, 06 Oct 2025 21:04:18 +0000
Message-ID: <446030.c3374124418@nixpkgs.nixlore.dev>
In-Reply-To: <446030@nixpkgs.nixlore.dev>
References: <446030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446030#issuecomment-3374124418
X-GitHub-Login: martinfarnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested it on a different computer and I needed to add the following to my configuration.nix before the my picoscope 3206B was recognised. Are we missing something in the new revision ?
```
  services.udev.extraRules = ''
  SUBSYSTEM=="usb", ATTR{idVendor}=="0ce9", ATTR{idProduct}=="1012", TAG+="uaccess", MODE="0664",
 GROUP="plugdev"
  '';
```
