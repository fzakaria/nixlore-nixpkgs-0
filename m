From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Thu, 29 Oct 2026 12:45:21 +0000
Message-ID: <552103.c6497036269@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-6497036269
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will this work with release [v1.0.0](https://github.com/stalwartlabs/stalwart/releases/tag/v1.0.0) ?

I just migrated my config from 0.16 to 1.0, using the `provision` module. The schema changes were correctly reported by the NDJSON generation and could be thereby fixed quite easily.

I didn't have to migrate any state/DB, since this is basically a "from scratch" setup, so I wiped `/var/lib/stalwart`.
Before wiping it `stalwart-provision` failed silently (no messages in journal, only terminating like this:
```
Oct 29 12:42:13 mail-prod-2b27 systemd[1]: Starting Stalwart Configuration Provisioning...
Oct 29 12:42:17 mail-prod-2b27 systemd[1]: stalwart-provision.service: Control process exited, code=killed, status=15/TERM
Oct 29 12:42:17 mail-prod-2b27 systemd[1]: stalwart-provision.service: Failed with result 'signal'.
Oct 29 12:42:17 mail-prod-2b27 systemd[1]: Stopped Stalwart Configuration Provisioning
```

EDIT: Turns out, there were expected error messages and a startup failure of `stalwart.service`:
```
Oct 29 12:42:13 mail-prod-2b27 systemd[1]: Starting Stalwart Server...
Oct 29 12:42:13 mail-prod-2b27 systemd[1]: Started Stalwart Server.
Oct 29 12:42:13 mail-prod-2b27 stalwart[136134]: Server startup error (server.startup-error): details = The data store was created by a Stalwart version prior to 1.0 and cannot be opened by this version.
Oct 29 12:42:13 mail-prod-2b27 systemd[1]: stalwart.service: Main process exited, code=exited, status=1/FAILURE
Oct 29 12:42:13 mail-prod-2b27 systemd[1]: stalwart.service: Failed with result 'exit-code'.
```
So I'm wondering, whether `stalwart-provision.service` lacks a [`BindsTo=stalwart.service`](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#BindsTo=) and an [`After=stalwart.service`](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#After=) to not run, as long as `stalwart.service` isn't up and running yet.
