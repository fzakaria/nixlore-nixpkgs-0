From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmisson: use umask from settings
Date: Sat, 26 Jul 2025 08:23:10 +0000
Message-ID: <428268.c3121491178@nixpkgs.nixlore.dev>
In-Reply-To: <428268@nixpkgs.nixlore.dev>
References: <428268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428268#issuecomment-3121491178
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UMask is applied to files and directories during file and foder creation (new folders get permissions 777 & umask, and files 666 & umask) .As it stands now, there is no way for the user to change the Umask, even though the option is defined in the module. 
>     * `Umask = cfg.settings.umask` would be incorrect when `cfg.package == pkgs.transmission_3` because `18` would not be understood correctly by systemd. So this direct approach seems doomed.

This could be fixed with a quick conversion if transmission 3 is used, i believe.

>     * What directories or files does systemd create that make you want to change their permissions by changing systemd's `Umask=`? Because AFAIK its only use is for ancestor directories to `BindPaths=` and the like, and I don't see why you need to change them from `711` (ie. `Umask=066`) because transmission is not supposed to write to them. But maybe you have problems because you disabled `RootDirectory=` to begin with and thus systemd creates those directories globally instead of within its own chroot.

As far as i understand it, transmission makes the files and folders affected by UMask, since all those ISO's i'm downloading get "created" by the transmission service. 

>     * There should be no need to use `mkForce` on `StateDirectoryMode` which uses `mkDefault`.

hehe yea i needed it for the rest of the options and just copy pasted. That said, I believe `StateDirectoryMode` overwrites the mode set by `activationScripts.transmission-daemon`.

>     * I have to investigate to know better, but I'm quite surprised we cannot somehow make `RootDirectory=` work inside a `nixos-container`, is the error still related to `/run/transmission/run/host/.os-release-stage/`?

I'll get back to you on this one, i think the issue linked is still semi- active/relevant
