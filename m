From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: systemd-run in nextcloud-occ may leak secrets to the journal
Date: Mon, 27 Apr 2026 11:09:17 +0000
Message-ID: <513470.c4326467018@nixpkgs.nixlore.dev>
In-Reply-To: <513470@nixpkgs.nixlore.dev>
References: <513470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513470#issuecomment-4326467018
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, we can work around the immediate issue by adding `--description "OCC"` to it.

That being said

* the cmdline is usually world-readable, so secrets shouldn't belong there in the first place (I agree that logs persist this so it makes things strictly worse, I'm only saying that while this has a security implication, I consider the severity relatively low).
* this is not a complete solution: on systems with `polkit` this is not enough:

```
systemd-run --description "foo" -- /bin/sh -c 'echo hi'
```

```
Apr 27 12:02:06 snens polkitd[1886]: Operator of unix-session:3 successfully authenticated as unix-user:ma27 to gain TEMPORARY authorization for action org.freedesktop.systemd1.manage-units for system-bus-name::1.32608 [systemd-run --description foo -- /bin/sh -c echo hi] (owned by unix-user:ma27)
Apr 27 12:02:06 snens systemd[1]: Started foo.
```
