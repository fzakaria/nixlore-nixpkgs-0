From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS: ArchiSteamFarm: Copy Bot Configs on Startup
Date: Mon, 23 Feb 2026 12:02:31 +0000
Message-ID: <493291.c3944361090@nixpkgs.nixlore.dev>
In-Reply-To: <493291@nixpkgs.nixlore.dev>
References: <493291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493291#issuecomment-3944361090
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking about this a bit more, and I think I came up with a solution for properly deleting declarative bots when they're removed from the nix config. Previously, it was using the ASF-Bots script to *try* and do this, though as I pointed out, it doesn't do a particularly *good* job of it. With the copies made with this PR, there's no way to tell what is a declarative bot and what is an imperative bot, so nothing gets deleted. One option would be to write empty files with a custom extension to the data directory to indicate which bot configs are declaritive. We can then use those files to decide which bots to remove. So something like this:

```nix
''
  for f in config/*.nixbot; do
    rm "$f" "''${f%.nixbot}"
  done

  ${lib.concatStrings (
    map (x: ''
      cp --no-preserve=mode '${x}' 'config/${lib.getName x}'
      touch 'config/${lib.getName x}.nixbot'
    '') (lib.mapAttrsToList mkBot cfg.bots)
  )}
''
```

This probably needs to be modified to handle edge cases, but this is good enough to explain my intent. Would this be a good idea? I could also see an argument that, due to the copies being made of declarative bots being "mutable", any removed declarative bots should be kept as imperative bots, so I'll wait on feedback before adding this to the PR.

EDIT: I tested the script locally, and realized it requires `shopt -s nullglob` in this form. I don't know if that's a problem (since it's Bash specific), but it should be possible to work around it with something like `find` or `[[ -f "$f" ]]` if it is.
