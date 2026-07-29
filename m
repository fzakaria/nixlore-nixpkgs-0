From: "MoltenMonster" <MoltenMonster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPV: using both custom scripts and a custom ffmpeg package?
Date: Wed, 29 Jul 2026 17:16:43 +0000
Message-ID: <546938.c5121178066@nixpkgs.nixlore.dev>
In-Reply-To: <546938@nixpkgs.nixlore.dev>
References: <546938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546938#issuecomment-5121178066
X-GitHub-Login: MoltenMonster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got good answers [here](https://discourse.nixos.org/t/how-to-make-mpv-scripts-work/79219/4) and came up with a solution:

```nix
    (pkgs.mpv.override {
      scripts = [
        pkgs.mpvScripts.modernz
        pkgs.mpvScripts.thumbfast
      ];
      mpv-unwrapped = pkgs.mpv-unwrapped.override {
        ffmpeg = ffmpeg-full;
      };
    })
```
