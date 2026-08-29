From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: `paperless-manage` fails with sudo usage error when run as root (regression from #550923)
Date: Sat, 29 Aug 2026 04:08:33 +0000
Message-ID: <557564.c5460243943@nixpkgs.nixlore.dev>
In-Reply-To: <557564@nixpkgs.nixlore.dev>
References: <557564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557564#issuecomment-5460243943
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * **Operator precedence.** Function application binds tighter than `+`, so this is `(lib.optionalString enableRedis " -g ") + redisServer.group`, not `lib.optionalString enableRedis (" -g " + redisServer.group)`. With `enableRedis = false` the flag is dropped but the bare group name is still spliced into the command line — and `redisServer.group` is evaluated even though no `services.redis.servers.paperless` exists in that configuration.

That's my bad. Looking at it now it seems obvious, not sure how I missed that.

> * **sudo takes at most one `-g`.** Even with the parenthesization fixed, the redis-enabled case produces `sudo -u paperless -g paperless -g redis-paperless -E …`, and the second `-g` makes sudo exit with its usage text (trivially reproducible: `sudo -g root -g root true`). More fundamentally, `-g` sets the _primary_ group — sudo has no flag to add _supplementary_ groups, so this approach cannot grant "paperless's groups plus the redis group" at all.

That is incredibly odd. I swear I tested this, specifically checking to see that passing `-g` twice worked. I must have autopiloted and used `su` instead - specifying `-g` twice works there. As of just now, I ran:
```shell
[root@redacted:~]# su gramdalf -g avahi -g fwupd-refresh

/root🔒
❯ id
uid=1000(gramdalf) gid=997(fwupd-refresh) groups=997(fwupd-refresh),999(avahi)
```
`su` provides the option `-G` for supplementary groups explicitly, but it seems that specifying primary group twice (`-g`) is also accepted (with the latter becoming the primary group). Notably, this only works while the user is `root` - otherwise it fails with:
```
su: only root can specify alternative groups
```

Is using `su` acceptable here? I'm not sure of the implications.

> Drop the `-g` flags from the wrapper and express the requirement as group membership instead, e.g. add `redisServer.group` to the paperless user's `extraGroups` when `enableRedis` — `sudo -u paperless` then picks up all of the user's supplementary groups automatically.

Part of the reason for the change is that I have a setup where `services.paperless.user` is not created with `users.users.*`, which means that adding the group to `extraGroups` is impossible in this case. See #548134 for more details.

Here's a rough draft of what a fix would look like, assuming `su` is available in the `wrapperDir`:
```nix
"su='exec ${config.security.wrapperDir}/su -u ${cfg.user} -g ${cfg.group} ${
  lib.optionalString enableRedis (" -G " + redisServer.group)
} -c'"
```
I'm not sure if `-c` will work the same in this case, since it sounds like it might execute the command through a shell rather than directly - I'm not sure. I can't personally test this right away.
