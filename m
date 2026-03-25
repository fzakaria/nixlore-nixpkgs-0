From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 25 Mar 2026 21:00:33 +0000
Message-ID: <446307.c4129749184@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4129749184
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried c175c0d78c3ad69ceb5d710786d67dee7db33e46 (without deleting anything before), the update is stuck on restarting the crowdsec service. Even if I restart the service manually, the post-update never seems to finish until ctrl+c'ed.

```
setting up /etc...
Setting up osinfo database...
osinfo database setup finished
reloading user units for gaj...
restarting sysinit-reactivation.target
starting the following units: crowdsec.service
⏱ 4m51s
```

```
journalctl -xeu crowdsec.service --follow
mars 25 21:47:55 mjolnir systemd[1]: Started CrowdSec Security Engine.
░░ Subject: A start job for unit crowdsec.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit crowdsec.service has finished successfully.
░░ 
░░ The job identifier is 8178.
mars 25 21:47:55 mjolnir crowdsec[213204]: time="2026-03-25T21:47:55+01:00" level=info msg="Starting processing data"
mars 25 21:47:55 mjolnir crowdsec[213204]: time="2026-03-25T21:47:55+01:00" level=info msg="Starting tail (offset: 0, whence: 2)" file=/var/log/nginx/access.log module=acquisition.file type=file
mars 25 21:47:55 mjolnir crowdsec[213204]: time="2026-03-25T21:47:55+01:00" level=info msg="Starting tail (offset: 0, whence: 2)" file=/var/log/nginx/error.log module=acquisition.file type=file
mars 25 21:47:55 mjolnir crowdsec[213204]: time="2026-03-25T21:47:55+01:00" level=info msg="Spawning process" command="journalctl --follow -n 0 _SYSTEMD_UNIT=podman-home-assistant.service" module=acquisition.journalctl src="journalctl-_SYSTEMD_UNIT=podman-home-assistant.service" type=journalctl
mars 25 21:47:55 mjolnir crowdsec[213204]: time="2026-03-25T21:47:55+01:00" level=info msg="Spawning process" command="journalctl --follow -n 0 _SYSTEMD_UNIT=sshd.service" module=acquisition.journalctl src="journalctl-_SYSTEMD_UNIT=sshd.service" type=journalctl
mars 25 21:47:55 mjolnir crowdsec[213204]: time="2026-03-25T21:47:55+01:00" level=info msg="127.0.0.1 - [Wed, 25 Mar 2026 21:47:55 CET] \"POST /v1/usage-metrics HTTP/1.1 201 897.226µs \"crowdsec/v1.7.6-linux\" \"" module=lapi
mars 25 21:47:55 mjolnir crowdsec[213204]: time="2026-03-25T21:47:55+01:00" level=info msg="attempt 1 out of 2"
mars 25 21:48:55 mjolnir crowdsec[213204]: time="2026-03-25T21:48:55+01:00" level=info msg="127.0.0.1 - [Wed, 25 Mar 2026 21:48:55 CET] \"GET /v1/heartbeat HTTP/1.1 200 281.336µs \"crowdsec/v1.7.6-linux\" \"" module=lapi
mars 25 21:49:55 mjolnir crowdsec[213204]: time="2026-03-25T21:49:55+01:00" level=info msg="127.0.0.1 - [Wed, 25 Mar 2026 21:49:55 CET] \"GET /v1/heartbeat HTTP/1.1 200 207.367µs \"crowdsec/v1.7.6-linux\" \"" module=lapi
mars 25 21:50:55 mjolnir crowdsec[213204]: time="2026-03-25T21:50:55+01:00" level=info msg="127.0.0.1 - [Wed, 25 Mar 2026 21:50:55 CET] \"GET /v1/heartbeat HTTP/1.1 200 301.083µs \"crowdsec/v1.7.6-linux\" \"" module=lapi
mars 25 21:51:55 mjolnir crowdsec[213204]: time="2026-03-25T21:51:55+01:00" level=info msg="127.0.0.1 - [Wed, 25 Mar 2026 21:51:55 CET] \"GET /v1/heartbeat HTTP/1.1 200 306.223µs \"crowdsec/v1.7.6-linux\" \"" module=lapi
mars 25 21:52:55 mjolnir crowdsec[213204]: time="2026-03-25T21:52:55+01:00" level=info msg="127.0.0.1 - [Wed, 25 Mar 2026 21:52:55 CET] \"GET /v1/heartbeat HTTP/1.1 200 364.131µs \"crowdsec/v1.7.6-linux\" \"" module=lapi
mars 25 21:53:55 mjolnir crowdsec[213204]: time="2026-03-25T21:53:55+01:00" level=info msg="127.0.0.1 - [Wed, 25 Mar 2026 21:53:55 CET] \"GET /v1/heartbeat HTTP/1.1 200 220.232µs \"crowdsec/v1.7.6-linux\" \"" module=lapi
mars 25 21:54:55 mjolnir crowdsec[213204]: time="2026-03-25T21:54:55+01:00" level=info msg="127.0.0.1 - [Wed, 25 Mar 2026 21:54:55 CET] \"GET /v1/heartbeat HTTP/1.1 200 248.886µs \"crowdsec/v1.7.6-linux\" \"" module=lapi
```

Apart from this strange problem, completions are "working", cscli setup is fixed and cscli hubtest list gives the `mkdir /.cache: read-only file system` error
