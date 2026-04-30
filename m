From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam missing Library: Persists through NixOS re-installation.
Date: Thu, 30 Apr 2026 15:29:30 +0000
Message-ID: <514891.c4353815862@nixpkgs.nixlore.dev>
In-Reply-To: <514891@nixpkgs.nixlore.dev>
References: <514891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514891#issuecomment-4353815862
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, reinstalling is unlikely to fix 90% of problems on NixOS (since the whole point is to avoid statefulness) - at most it would resolve things like store corruption issues if your disk messed itself up, and a store repair didn't work.

Anyway, thanks for the details. I wanted to make sure there wasn't something obvious (to me) that was causing this, and I don't see anything vastly concerning immediately.

Do note, these lines are probably doing nothing (since `environment.systemPackages` won't do anything with these):


> #misc
> 		SDL2 #Supposed to make Steam input work properly.
> 		linuxKernel.packages.linux_zen.xpadneo #Xbox input driver



In any case, I'll tag the steam team: @atemu @k900 @mkg20001


By the way, did you happen to test this with the flatpak version of Steam as well, just to rule out a possible packaging bug in nixpkgs?
