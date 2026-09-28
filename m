From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ly: add default session_log setting back
Date: Mon, 28 Sep 2026 12:37:46 +0000
Message-ID: <567529.c5869968337@nixpkgs.nixlore.dev>
In-Reply-To: <567529@nixpkgs.nixlore.dev>
References: <567529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567529#issuecomment-5869968337
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Logs are printed to stdout and stderr by default which can be captured by systemd, which is better than a file managed by ly itself

Not entirely true:
- On bare metal no logs on stdout/stderr
- Partial(?) logs in systemd
- File handled in this PR will get created for some kind of logs. Its empty for me but it keeps getting created.

```
~ 
> journalctl -eb0 --no-pager -u display-manager
Sep 28 13:08:08 9l-zephyr systemd[1]: Started Display Manager.
Sep 28 13:08:23 9l-zephyr ly[1974]: gkr-pam: unable to locate daemon control file
Sep 28 13:08:23 9l-zephyr ly[1974]: gkr-pam: stashed password to try later in open session
Sep 28 13:08:23 9l-zephyr ly[1974]: pam_unix(ly:session): session opened for user 9l(uid=1000) by (uid=0)
Sep 28 13:08:24 9l-zephyr ly[1974]: gkr-pam: gnome-keyring-daemon started properly and unlocked keyring

~ 
> cat ~/ly-session.log 

~ 
> 
```

This PR is important to limit home directory littering
