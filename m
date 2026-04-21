From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixos-rebuild-ng (darwin, sandbox issue)
Date: Tue, 21 Apr 2026 12:52:29 +0000
Message-ID: <511860.c4288666240@nixpkgs.nixlore.dev>
In-Reply-To: <511860@nixpkgs.nixlore.dev>
References: <511860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511860#issuecomment-4288666240
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like there was a previous reply that got deleted (about nixos-hardware) -- I think that's just from the test, I don't have nixos-hardware anywhere in the flake that is used to build all of my nixos and darwin systems.

Yes, that was misleading, `nixos-hardware` is coming from the mock itself.

> > Now it is working, but I still can't reproduce this failure:
> 
> Weird.
> 
> Do you have any extra sandbox paths?
> 
> ```
> $ nix config show | grep sandbox
> darwin-log-sandbox-violations = false
> sandbox = true
> sandbox-fallback = false
> sandbox-paths = /System/Library/Frameworks /System/Library/PrivateFrameworks /bin/bash /bin/sh /nix/store /private/tmp /private/var/tmp /usr/lib
> ```

```
$ nix config show | grep sandbox
darwin-log-sandbox-violations = false
sandbox = false
sandbox-fallback = false
sandbox-paths = /System/Library/Frameworks /System/Library/PrivateFrameworks /bin/bash /bin/sh /private/tmp /private/var/tmp /usr/lib
```
