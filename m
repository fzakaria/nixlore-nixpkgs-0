From: "stupidcomputer" <stupidcomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/logkeys: Service starts before device file is created
Date: Sat, 14 Mar 2026 04:46:18 +0000
Message-ID: <499330.c4059526958@nixpkgs.nixlore.dev>
In-Reply-To: <499330@nixpkgs.nixlore.dev>
References: <499330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499330#issuecomment-4059526958
X-GitHub-Login: stupidcomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. The way I see it, there are two cases.
1. There is a device node specified, in which case we transform the .device attribute and fill in the after= attribute for the systemd unit. This is fine.
2. When there is no device node specified, it's not immediately clear what logkeys does. Reading the man page, I get the impression that it "figures out" what the keyboard device node is, but I'm unsure how that process actually works.

A hacky way to address case 2 is to make the service require getty.target. Presumably, when your console login prompts are initialized, all the input devices you'd want to log would be initialized, too. Or perhaps make the service restart with exponential backoff? A combination of the two?
