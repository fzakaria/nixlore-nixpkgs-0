From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacetimedb: 1.12.0 -> 2.0.3
Date: Sat, 28 Feb 2026 18:19:23 +0000
Message-ID: <494538.c3977531636@nixpkgs.nixlore.dev>
In-Reply-To: <494538@nixpkgs.nixlore.dev>
References: <494538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494538#issuecomment-3977531636
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, discovered that `spacetime version` seems to be broken:

```
❮ spacetime version
Saving config to /home/felix/.config/spacetime/cli.toml.
Error: exec failed for /home/felix/.local/bin/spacetime

Caused by:
    No such file or directory (os error 2)
```

I think `$HOME/.local/bin` is the default installation dir when using the project's online installation script, so that might be why it's checking there?

Edit: 

Ah, `spacetime version` is for managing installed versions, not to show the currently installed version, which is done by `spacetime --version`:

```
❮ spacetime --version
spacetime Path: /nix/store/6w5aaq3mvf3kzrn6lngn3zwi9kpza3rv-spacetimedb-2.0.2/bin/spacetime
Commit: refs/tags/v2.0.2
spacetimedb tool version 2.0.2; spacetimedb-lib version 2.0.2;
```

Which works just fine. I guess it makes sense that version-management implemented by the tool itself is not support (currently). But I don't know if this is a regression :thinking: 

@akotro since you're the maintainer, do you happen to know/have an opinion on this? Thx :pray:
