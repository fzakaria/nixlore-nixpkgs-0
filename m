From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mindustry or mindustry-wayland: no sound
Date: Thu, 07 Aug 2025 11:24:55 +0000
Message-ID: <431572.c3163669006@nixpkgs.nixlore.dev>
In-Reply-To: <431572@nixpkgs.nixlore.dev>
References: <431572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431572#issuecomment-3163669006
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly, I *can't* reproduce this. I have

```nix
services.pipewire = {
  enable = true;
  alsa.enable = true;
  alsa.support32Bit = true;
  pulse.enable = true;
  jack.enable = true;
};
```

(and verified with `nixos-rebuild repl` `config.services.pulseaudio.enable` being `false`), so the only difference in sound config should be `services.pipewire.jack.enable = true;` which presumably doesn't make a difference.

Also, mindustry has this output for me when launching:

```
[I] [Core] Initialized SDL v2.32.56
[I] [Audio] Initialized SoLoud 202111 using MiniAudio at 44100hz / 900 samples / 2 channels
```

have you tried backing up your save and resetting it to stock?
