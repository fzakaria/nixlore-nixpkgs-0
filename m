From: "SebastianStork" <SebastianStork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: enrolling into the console doesn't work
Date: Sat, 27 Sep 2025 20:50:32 +0000
Message-ID: <446764.c3342038767@nixpkgs.nixlore.dev>
In-Reply-To: <446764@nixpkgs.nixlore.dev>
References: <446764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446764#issuecomment-3342038767
X-GitHub-Login: SebastianStork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my troubleshooting I also discovered that there's a superfluous `]` [here](https://github.com/NixOS/nixpkgs/blob/a5309fcd53ef6764fa075614b6d643a196724d30/nixos/modules/services/security/crowdsec.nix#L590). 

I think it would be a good idea to convert the `writeShellScriptBin` into an `writeShellApplication`. That would mean we could avoid further trouble by putting `cscli` and `pkgs.coreutils` into the `runtimeInputs` and also guaranteeing some correctness by having the shellchecker automatically validate it.
