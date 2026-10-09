From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iocaine: fix address family restrictions
Date: Fri, 09 Oct 2026 19:44:27 +0000
Message-ID: <571630.r5474642736@nixpkgs.nixlore.dev>
In-Reply-To: <571630@nixpkgs.nixlore.dev>
References: <571630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571630#pullrequestreview-5474642736
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually, after a few hours have passed, we've noticed a new, exciting type of failure from cherry-picking this patch, LOL.

`iocaine.service` systemd unit has `Type=notify` (not `simple`, which we initially expected). According to `systemd.service.5`:

```
Behavior of notify is similar to exec; however, it is expected that the service sends a "READY=1" notification message via sd_notify(3) or an equivalent call when it has finished starting up. systemd will proceed with starting follow-up units after this notification message has been sent. If this option is used, NotifyAccess= (see below)  should be set to open access to the notification socket provided by systemd. If NotifyAccess= is missing or set to none, it will be forcibly set to main.
```

Soo, `sd_notify` is supposed to be used... And it's a socket. So, `AF_UNIX` permissions is *necessary*, always. And if it's not provided, then Iocaine unit has status of `Active: activating (start)`, while *clearly working*, and systemd never gets the socket message; so it thinks that the unit has failed to start, and restarts it with a timeout.

Adding `AF_UNIX` solved the constant restarts issue and got our `iocaine.service` into `active (running)`. Was difficult to debug, thank stars we have alerts.
