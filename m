From: "hrenard" <hrenard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Thu, 28 May 2026 21:16:19 +0000
Message-ID: <501051.c4568366405@nixpkgs.nixlore.dev>
In-Reply-To: <501051@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#issuecomment-4568366405
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks ! It works for me 😄
> > I have 2 suggestions:
> >
> > 1. Add a `environmentFile` option to easily inject secrets via sops. For some reason when using `_FILE` vars, Yamtrack tries to access the secret parent folder and fails.
> > 2. Maybe `bindsTo` all units to the target to make it easy to restart all ?
>
> Glad to hear it's working for you.
>
> I considered adding an environment file option but I specifically decided against it because yamtrack already provides options for that. I didn't know there were problems with it so maybe we should add that option, I think it would probably be better to fix it upstream though. Until then you could probably just set `systemd.services.yamtrack-<...>.serviceConfig.EnvironmentFile` yourself.
>
> Regarding the systemd target, I'm not an expert in this topic but looking at the documentation I think `partOf` would make more sense than `bindsTo`. I'm gonna test it later.

Yeah, you're right, it's always better to fix upstream. I'll open an issue there.

 Indeed, `partOf` should totally suffice for this use case.
