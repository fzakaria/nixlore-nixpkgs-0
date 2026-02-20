From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Fri, 20 Feb 2026 22:40:57 +0000
Message-ID: <492341.c3937490506@nixpkgs.nixlore.dev>
In-Reply-To: <492341@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#issuecomment-3937490506
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coming from https://github.com/NixOS/nixpkgs/issues/482345 -- thanks for the help. I've continued working on this but keep getting libraop binaries that crashes after a few seconds.

Actually, looks like this one does too:

```
$ nix build github:SuperSandro2000/nixpkgs/music-assistant-airplay#libraop
$ ./result/bin/cliraop -alac -secret 'MyPairedSecret' -volume 50 192.168.0.147 /path/to/audio.m4a
[15:38:17.816] main:480 Binding to 192.168.0.147 [eno1] with mask 0xffffff00
[15:38:17.816] main:537 Using existing audio source: /path/to/audio.m4a (file)
[15:38:17.816] raopcl_create:716 [0x55720271dfc0]: using ALAC coding
Segmentation fault         (core dumped) /result/bin/cliraop -alac -secret 'MyPairedSecret' -volume 50 192.168.0.147 /path/to/audio.m4a
```

I got a working binary when I built on Arch, but from nixos I get this crash right after `using ALAC coding`.
