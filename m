From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/vaultwarden: fix test
Date: Thu, 13 Nov 2025 13:56:33 +0000
Message-ID: <460202.rc2523569268@nixpkgs.nixlore.dev>
In-Reply-To: <460202.rc2512117580@nixpkgs.nixlore.dev>
References: <460202@nixpkgs.nixlore.dev> <460202.rc2512117580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460202#discussion_r2523569268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
> @@ -210,9 +210,6 @@ let
>                    output = json.loads(client.succeed(f"bw --nointeraction --raw --session {key} list items"))
>  
>                    assert output[0]['login']['password'] == "${storedPassword}"
> -
> -              with subtest("Check systemd unit hardening"):
> -                  server.log(server.succeed("systemd-analyze security vaultwarden.service | grep -v ✓"))

This is going to regularly regress on systemd updates and I am not interested in micro managing exclusions here. We are currently OK which is OK.

> → Overall exposure level for vaultwarden.service: 1.9 OK 🙂

ALso I think that command is generally broken and will always fail. Probably something in systemd changed:

```
 ➜ systemd-analyze security vaultwarden.service | grep -v ✓
  NAME                                                        DESCRIPTION                                                                                         EXPOSURE
✗ SystemCallFilter=~@resources                                System call allow list defined for service, and @resources is included (e.g. ioprio_set is allowed)      0.2
✗ SystemCallFilter=~@privileged                               System call allow list defined for service, and @privileged is included (e.g. chown is allowed)          0.2
✗ RootDirectory=/RootImage=                                   Service runs within the host's root directory                                                            0.1
✗ NoNewPrivileges=                                            Service processes may acquire new privileges                                                             0.2
✗ PrivateDevices=                                             Service potentially has access to hardware devices                                                       0.2
✗ RestrictAddressFamilies=~AF_UNIX                            Service may allocate local sockets                                                                       0.1
✗ RestrictAddressFamilies=~AF_(INET|INET6)                    Service may allocate Internet sockets                                                                    0.3
✗ PrivateNetwork=                                             Service has access to the host's network                                                                 0.5
✗ PrivateUsers=                                               Service has access to other users                                                                        0.2
✗ DeviceAllow=                                                Service has a device ACL with some special devices: char-rtc:r                                           0.1
✗ IPAddressDeny=                                              Service does not define an IP address allow list                                                         0.2
✗ ProtectProc=                                                                                                                                                         0.1

→ Overall exposure level for vaultwarden.service: 1.9 OK 🙂
```

and from that vaultwarden cannot change RestrictAddressFamilies, PrivateNetwork or IPAddressDeny as it would break the service.
