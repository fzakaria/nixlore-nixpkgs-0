From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: music-assistant: generated systemd unit leads to seccomp violation coredump
Date: Sat, 04 Apr 2026 18:24:36 +0000
Message-ID: <506696.c4187539083@nixpkgs.nixlore.dev>
In-Reply-To: <506696@nixpkgs.nixlore.dev>
References: <506696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506696#issuecomment-4187539083
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We explicitly whitelist `mbind` in https://github.com/NixOS/nixpkgs/blob/6201e203d09599479a3b3450ed24fa81537ebc4e/nixos/modules/services/audio/music-assistant.nix#L180 since #473061.

So what you are seeing is odd. You should be able to see `mbind` when running `systemctl show --no-pager -p SystemCallFilter music-assistant.service`.

Are you mixing channels by chance?
