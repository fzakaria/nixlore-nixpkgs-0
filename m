From: "k-rodgers" <k-rodgers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $HOME set to / when moving from 25.05 channel to 25.11
Date: Tue, 20 Jan 2026 03:29:59 +0000
Message-ID: <481635.c3770859411@nixpkgs.nixlore.dev>
In-Reply-To: <481635@nixpkgs.nixlore.dev>
References: <481635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481635#issuecomment-3770859411
X-GitHub-Login: k-rodgers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please post the output of `nixos-option users.users.kyle.home`.
> 
> If that doesn't illuminate things, please share your config.

Here is what it is on 25.05 (where it works):

```
[kyle@server:~]$ nixos-option users.users.$(whoami).home
Value:
  "/home/kyle"

Default:
  "/var/empty"

Type:
  absolute path, not containing newlines or colons

Description:
  The user's home directory.

Declared by:
  /nix/store/4jnnysmn3mpb7ndi3i71zlc0qj73srkc-nixos-25.05/nixos/nixos/modules/config/users-groups.nix

Defined by:
  /nix/store/4jnnysmn3mpb7ndi3i71zlc0qj73srkc-nixos-25.05/nixos/nixos/modules/config/users-groups.nix
```

And here it is on 25.11 (not working):

```
[kyle@server:/home/kyle]$ nixos-option users.users.$(whoami).home
warning: $HOME ('/') is not owned by you, falling back to the one defined in the 'passwd' file ('/home/kyle')
Value:
  "/home/kyle"

Default:
  "/var/empty"

Type:
  absolute path, not containing newlines or colons

Description:
  The user's home directory.

Declared by:
  /nix/store/r9j0f57xak49w8yziw962bh0ykrv6dil-nixos-25.11/nixos/nixos/modules/config/users-groups.nix

Defined by:
  /nix/store/r9j0f57xak49w8yziw962bh0ykrv6dil-nixos-25.11/nixos/nixos/modules/config/users-groups.nix
```

I'm happy to post configs if you think it'd be helpful. Thanks for your time!
