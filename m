From: "CarsonF" <CarsonF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klipper-flash: derive -s/--start for stm32 boards
Date: Fri, 21 Aug 2026 14:50:49 +0000
Message-ID: <555064.c5371478649@nixpkgs.nixlore.dev>
In-Reply-To: <555064@nixpkgs.nixlore.dev>
References: <555064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555064#issuecomment-5371478649
X-GitHub-Login: CarsonF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does, but I see how it looks confusing.
The `match` function requires the whole line to match, not just a sub string within it.
So a `#` starting line will never satisfy the complete line pattern given.
```shell
nix eval --expr 'builtins.match "CONFIG_MCU=\"?([a-zA-Z0-9_]+)\"?.*" "# CONFIG_MCU=\"asdf\""'
# null - no match
```

Previously there was a `.*` before the key name (CONFIG_MCU), so the whole file was checked and a commented out line could've satisfied that. Now it is by-line match, and the line has to start with the key name.
This does break hand edits that add spacing before the key name, so I can strip/trim that out too if you want.
