From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 31 Mar 2026 05:48:37 +0000
Message-ID: <446307.c4160089177@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4160089177
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I got this error:
> 
> ```
> - Exactly one of users.users.crowdsec.isSystemUser and users.users.crowdsec.isNormalUser must be set.
> ```
> 
> I suppose it's because of this part of my config, that exposes some directories to crowdsec:
> 
> ```nix
>     systemd.services.crowdsec.serviceConfig = {
>       ReadOnlyPaths = [
>         "/var/log/vaultwarden"
>         "/var/log/nginx"
>       ];
>     };
> 
>     users.users.${config.services.crowdsec.user}.extraGroups = [
>       "nginx"
>       "log"
>     ];
> ```
> 
> So I removed the `users.users` part and it built successively.
> 
> But journalctl -xeu crowdsec shows there are some errors accessing journalctl:
> 
> ```
> mars 30 23:21:40 mjolnir crowdsec[2305087]: time="2026-03-30T23:21:40+02:00" level=info msg="127.0.0.1 - [Mon, 30 Mar 2026 23:21:40 CEST] \"GET /v1/decisions/stream?additional_pull=false&community_pull=false HTTP/1.1 200 22.513272ms >
> mars 30 23:21:49 mjolnir crowdsec[2305087]: time="2026-03-30T23:21:49+02:00" level=info msg="Spawning process" command="journalctl --follow -n 0 _SYSTEMD_UNIT=sshd.service" module=acquisition.journalctl src="journalctl-_SYSTEMD_UNIT=>
> mars 30 23:21:49 mjolnir crowdsec[2305087]: time="2026-03-30T23:21:49+02:00" level=info msg="Spawning process" command="journalctl --follow -n 0 _SYSTEMD_UNIT=podman-home-assistant.service" module=acquisition.journalctl src="journalc>
> mars 30 23:21:49 mjolnir crowdsec[2305087]: time="2026-03-30T23:21:49+02:00" level=warning msg="Got stderr: Hint: You are currently not seeing messages from other users and the system." module=acquisition.journalctl src="journalctl-_>
> mars 30 23:21:49 mjolnir crowdsec[2305087]: time="2026-03-30T23:21:49+02:00" level=warning msg="Got stderr:       Users in groups 'adm', 'systemd-journal', 'wheel' can see all messages." module=acquisition.journalctl src="journalctl->
> mars 30 23:21:49 mjolnir crowdsec[2305087]: time="2026-03-30T23:21:49+02:00" level=warning msg="Got stderr:       Pass -q to turn off this notice." module=acquisition.journalctl src="journalctl-_SYSTEMD_UNIT=sshd.service" type=journa>
> mars 30 23:21:49 mjolnir crowdsec[2305087]: time="2026-03-30T23:21:49+02:00" level=warning msg="Got stderr: No journal files were opened due to insufficient permissions." module=acquisition.journalctl src="journalctl-_SYSTEMD_UNIT=ss>
> mars 30 23:21:49 mjolnir crowdsec[2305087]: time="2026-03-30T23:21:49+02:00" level=warning msg="Got stderr: Hint: You are currently not seeing messages from other users and the system." module=acquisition.journalctl src="journalctl-_>
> mars 30 23:21:49 mjolnir crowdsec[2305087]: time="2026-03-30T23:21:49+02:00" level=warning msg="Got stderr:       Users in groups 'adm', 'systemd-journal', 'wheel' can see all messages." module=acquisition.journalctl src="journalctl->
> mars 30 23:21:49 mjolnir crowdsec[2305087]: time="2026-03-30T23:21:49+02:00" level=warning msg="Got stderr:       Pass -q to turn off this notice." module=acquisition.journalctl src="journalctl-_SYSTEMD_UNIT=podman-home-assistant.ser>
> mars 30 23:21:49 mjolnir crowdsec[2305087]: time="2026-03-30T23:21:49+02:00" level=warning msg="Got stderr: No journal files were opened due to insufficient permissions." module=acquisition.journalctl src="journalctl-_SYSTEMD_UNIT=po>
> mars 30 23:21:49 mjolnir crowdsec[2305087]: time="2026-03-30T23:21:49+02:00" level=error msg="datasource \"journalctl\": stream error: journalctl exited with error: exit status 1 (retrying)"
> mars 30 23:21:49 mjolnir crowdsec[2305087]: time="2026-03-30T23:21:49+02:00" level=info msg="datasource \"journalctl\": restarting stream in 10s"
> mars 30 23:21:49 mjolnir crowdsec[2305087]: time="2026-03-30T23:21:49+02:00" level=error msg="datasource \"journalctl\": stream error: journalctl exited with error: exit status 1 (retrying)"
> mars 30 23:21:49 mjolnir crowdsec[2305087]: time="2026-03-30T23:21:49+02:00" level=info msg="datasource \"journalctl\": restarting stream in 10s"
> ```
> 
> What's the recommended way to give crowdsec access to some paths (without changing anything to these path's permissions, ideally). Shouldn't we provide a user-friendly way to do so (with an option) ?

This is because the crowdsec user doesn't exist statically, only dynamically. Try this:

```nix
    systemd.services.crowdsec.serviceConfig = {
      ReadOnlyPaths = [
        "/var/log/vaultwarden"
        "/var/log/nginx"
      ];
      SupplementaryGroups = [
        "nginx"
        "log"
      ];
    };
```
