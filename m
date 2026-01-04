From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] throne: 1.0.8-unstable-2025-10-29 -> 1.0.13
Date: Sun, 04 Jan 2026 20:12:33 +0000
Message-ID: <475843.c3708389713@nixpkgs.nixlore.dev>
In-Reply-To: <475843@nixpkgs.nixlore.dev>
References: <475843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475843#issuecomment-3708389713
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tun-mode doesn't work at this PR, but maybe I'm missing something. Enabling Tun-mode
causes packet loss and high CPU load.

This may be because I was testing an XHTTP connection, which was only recently introduced.
For the same reason, I can't test it on version 1.0.8.

Tried to set `networking.firewall.enable = false;` and `programs.throne.tunMode.setuid = true;`, but no result.

Also tested on a clean Manjaro virtual machine, installed package [`throne-bin` from AUR][throne-bin],
which uses prebuilt `1.0.13` version from Throne releases. Tun-mode works, but with some differences:

- `sing-box` == `v1.12.14` in prebuilt Throne differs from `1.0.13` version, set in `nixpkgs`

- `xray core` version in prebuilt is not displayed (probably compiled without it)

- Prebuilt Throne GUI itself looks different, version in header not displayed and same XHTTP link
  recognized as different type of connection

Prebuilt:
![prebuilt](https://github.com/user-attachments/assets/f89901e8-a5d2-4384-83d9-66cd7c5c86f3)

Nixpkgs PR:
https://github.com/user-attachments/assets/5565179d-d48e-4464-b250-93b02d78487a

@barsikus007, @heinwol, could you please help, how to test the TUN mod?

[throne-bin]: https://aur.archlinux.org/packages/throne-bin
