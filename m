From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zoom-us: fix compatibility issue with pipewire
Date: Wed, 05 Nov 2025 21:01:02 +0000
Message-ID: <458736.c3493416091@nixpkgs.nixlore.dev>
In-Reply-To: <458736@nixpkgs.nixlore.dev>
References: <458736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458736#issuecomment-3493416091
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My settings are copied from https://nixos.wiki/wiki/PipeWire 
```
security.rtkit.enable = true;
services.pipewire = {
  enable = true;
  alsa.enable = true;
  alsa.support32Bit = true;
  pulse.enable = true;
  # If you want to use JACK applications, uncomment this
  #jack.enable = true;
};
programs.zoom-us.enable = true;
```

Symptoms before this PR:
- Only one device is listed in Zoom's audio setting - `sof-hda-dsp`
- Microphone does not work in Zoom

Symptoms after this PR:
- Actual devices are listed in Zoom's audio setting
- Microphone works in Zoom
