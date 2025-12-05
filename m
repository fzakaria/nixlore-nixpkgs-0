From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Fri, 05 Dec 2025 09:37:40 +0000
Message-ID: <456989.r3543834496@nixpkgs.nixlore.dev>
In-Reply-To: <456989@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#pullrequestreview-3543834496
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested this branch with this config in conjunction with with `snapserver` and it works fine:
```nix
  services.mpd = {
    enable = true;
    musicDirectory = "/media/music";
    network.listenAddress = "any";
    openFirewall = true;
    settings.audio_output = [
      {
        type = "fifo";
        name = "snapcast";
        path = "/run/snapserver/mpd";
        format = "48000:16:2";
        mixer_type = "software";
      }
    ];
  };
```

Reviewed-by: tobim <tobim@users.noreply.github.com>
