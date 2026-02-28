From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Sat, 28 Feb 2026 16:25:54 +0000
Message-ID: <492341.c3977380039@nixpkgs.nixlore.dev>
In-Reply-To: <492341@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#issuecomment-3977380039
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @n8henrie holy fucking hairball 🎉🚀🎉🚀🎉 I'VE GOT IT WORKING!!!

@SuperSandro2000 unfortunately I'm still getting a segfault with the most recent commit.

```console
$ git rev-parse HEAD
cea9e832a91b8a651adf9abdef47292c4d723471
$ nix build .#libraop
$ ./result/bin/cliraop -alac -secret 'SECRET-FROM-PAIRING' -volume 50 192.168.0.99 /path/to/music.m4a
[09:22:53.315] main:480 Binding to 192.168.0.99 [eno1] with mask 0xffffff00
[09:22:53.315] main:537 Using existing audio source: /path/to/music.m4a (file)
[09:22:53.316] raopcl_create:716 [0x55fab0446d70]: using ALAC coding
[09:22:53.317] main:650 Connecting to player: 192.168.0.99 (192.168.0.99:5000)
[09:22:53.421] raopcl_connect:1003 [0x55fab0446d70]: local interface 192.168.0.99
[09:22:53.446] exec_request:722 [0x55fab0444790]: Body data len 96
[09:23:03.508] exec_request:655 [0x55fab0444790]: response :  request failed
Segmentation fault         (core dumped) ./result/bin/cliraop -alac -secret 'SECRET-FROM-PAIRING' -volume 50 192.168.0.99 /path/to/music.m4a
```

FWIW I have used cliraop (built from source on Arch) with this exact audio file and it worked fine.
