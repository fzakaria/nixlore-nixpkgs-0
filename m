From: "Kalkaro" <Kalkaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: fails to launch
Date: Tue, 26 May 2026 01:23:31 +0000
Message-ID: <523427.c4538799482@nixpkgs.nixlore.dev>
In-Reply-To: <523427@nixpkgs.nixlore.dev>
References: <523427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523427#issuecomment-4538799482
X-GitHub-Login: Kalkaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Kalkaro try `programs.steam.gamescopeSession.enable = false;` + launching steam through the terminal without any flags (`steam`)

Unfortunately, that's exactly what I was trying to do in my case. After updating to the latest nixpkgs commit, I noticed that my steam wasn't launching with my auto-exec in hyprland.
I then tried to launch it via rofi, no success.
And then just through the terminal, like you said.
I get the `bwrap: Unexpected capabilities but not setuid, old file caps config?` error.

The only way i could get it to run is by running this:`capsh --delamb=cap_sys_nice -- -c 'steam %U'`

But this is more of a bandaid fix, not a real one
