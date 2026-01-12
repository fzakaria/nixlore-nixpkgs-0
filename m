From: "eightballocto" <eightballocto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ensure-printers: service fails during boot when host machine relies on wireless connectivity
Date: Mon, 12 Jan 2026 20:21:37 +0000
Message-ID: <478174.c3740342455@nixpkgs.nixlore.dev>
In-Reply-To: <478174@nixpkgs.nixlore.dev>
References: <478174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478174#issuecomment-3740342455
X-GitHub-Login: eightballocto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:
Adding these two lines:
```nix
systemd.services.ensure-printers.after = ["network-online.target"];
systemd.services.ensure-printers.wants = ["network-online.target"];
```
solved the issue completely without needing to manually add the printer. I discovered this solution [here](https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/). I'm wondering if this should be able to be set as an option for `ensurePrinters` as a boolean such as `waitForNetwork`.
