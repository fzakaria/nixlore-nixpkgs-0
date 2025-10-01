From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/phpfpm: add support for LoadCredential
Date: Wed, 01 Oct 2025 11:38:31 +0000
Message-ID: <442340.c3355922142@nixpkgs.nixlore.dev>
In-Reply-To: <442340@nixpkgs.nixlore.dev>
References: <442340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442340#issuecomment-3355922142
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > you can't just give the needed ownership to the secrets instead? this is misleading on a couple levels
> 
> No, I'm pretty sure that credentials use the permissions of the main process (which is sensible IMHO).

i mean the actual ownership that is needed... like give the secrets the same owner as the user of the pool - but yeah, that isn't always an ideal solution of course...


> Do you remember what the reason was (I remember you putting a lot of work into this).
> 
> But if this is something we can change, then yeah, I'm all for it.

yeah, back in the day i rewrote the `phpfpm` module a couple times trying to get better `systemd` integration... :sweat_smile:

at one point i had a module i was _really_ happy with... but it would have required changing the socket path which is a fairly disruptive change i didn't want to push through at that point - maybe i still have the code? my problem is that the current module is really showing its age and has accumulated too much cruft - not fun to hack on anymore :disappointed:

but yeah, if someone was willing to push through the pain of this breaking change i'm fairly confident (from my memory) we could run phpfpm rootless

... at one point i did have a sneaking idea to introduce a new `services.php-fpm` (as opposed to `services.phpfpm`) module which was written from scratch and done using all modern ideas, no cruft :smirk:
