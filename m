From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardware.opentabletdriver: Stuck on "Connecting to OpenTabletDriver Daemon" after upgrade to 25.11
Date: Tue, 09 Dec 2025 21:57:05 +0000
Message-ID: <469340.c3634452096@nixpkgs.nixlore.dev>
In-Reply-To: <469340@nixpkgs.nixlore.dev>
References: <469340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469340#issuecomment-3634452096
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for creating a minimal repro, but I still couldn't get that error.
I only did this modification to your repro and started it in a VM: https://github.com/gepbird/configuration-469340/commit/d679a4964086116ce18595aefe11488161b909ac

https://github.com/user-attachments/assets/280311a0-e653-428f-8817-4c2c48ab7119

From issues like this my first idea is the state of you machine: maybe you accidentally added otd to auto start and it's racing with the NixOS enabled service? Or some previously saved otd configuration is messing things up?

If you stop the service with `sudo systemctl stop --user opentabletdriver`, do you see otd running with `ps x | grep OpenTabletDriver`? If so, can you check which process started it with eg. `pstree`?
