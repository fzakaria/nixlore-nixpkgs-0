From: "pacjo" <pacjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netbird: Native ssh doesn't work, as created config isn't imported by openssh
Date: Sat, 23 May 2026 20:24:04 +0000
Message-ID: <523448.c4526442744@nixpkgs.nixlore.dev>
In-Reply-To: <523448@nixpkgs.nixlore.dev>
References: <523448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523448#issuecomment-4526442744
X-GitHub-Login: pacjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, I tried fixing it on my side, but failed.

If I understand correctly the `99-netbird.conf` file created by netbird uses `netbird` binary instead of `netbird-<client_name>` one. As such some things aren't set correctly - in my case sock path controlled by `NB_DAEMON_ADDR`.

Below is my troubleshooting:
```
~ ❯ ssh student@scir
2026-05-23T22:15:59.351+02:00 INFO ./caller_not_available:0: 2026/05/23 22:15:59 WARNING: [core] [Channel #1 SubChannel #2] grpc: addrConn.createTransport failed to connect to {Addr: "/var/run/netbird/sock", ServerName: "localhost", Attributes: {"<%!p(networktype.keyType=grpc.internal.transport.networktype)>": "unix" }, }. Err: connection error: desc = "transport: Error while dialing: dial unix /var/run/netbird/sock: connect: no such file or directory"
Error: SSH proxy: JWT authentication: request JWT auth: rpc error: code = Unavailable desc = connection error: desc = "transport: Error while dialing: dial unix /var/run/netbird/sock: connect: no such file or directory"

took 2s 
~ ❯ cat /etc/ssh/ssh_config.d/99-netbird.conf | grep -i netbird
# NetBird SSH client configuration
#   netbird service reconfigure --service-env NB_DISABLE_SSH_CONFIG=true
Match host "...,100.99.139.254,...,scir," exec "/nix/store/2888rf2b685nyn98pizha71r1qli0dsp-netbird-client-0.71.3/bin/netbird ssh detect %h %p"
    ProxyCommand /nix/store/2888rf2b685nyn98pizha71r1qli0dsp-netbird-client-0.71.3/bin/netbird ssh proxy %h %p


✦ ~ ❯ which netbird-default | first | cat $in.path
#! /nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash -e
export NB_CONFIG=${NB_CONFIG-'/var/lib/netbird-default/config.json'}
export NB_DAEMON_ADDR=${NB_DAEMON_ADDR-'unix:///var/run/netbird-default/sock'}
export NB_INTERFACE_NAME=${NB_INTERFACE_NAME-'nb-default'}
export NB_LOG_FILE=${NB_LOG_FILE-'console'}
export NB_LOG_LEVEL=${NB_LOG_LEVEL-'info'}
export NB_SERVICE=${NB_SERVICE-'netbird-default'}
export NB_STATE_DIR=${NB_STATE_DIR-'/var/lib/netbird-default'}
export NB_WIREGUARD_PORT=${NB_WIREGUARD_PORT-'51820'}
exec "/nix/store/2888rf2b685nyn98pizha71r1qli0dsp-netbird-client-0.71.3/bin/netbird"  "$@" 


✦ ~ ❯ ls /var/run/netbird*
╭───┬──────────────────────────┬──────┬──────┬────────────────╮
│ # │           name           │ type │ size │    modified    │
├───┼──────────────────────────┼──────┼──────┼────────────────┤
│ 0 │ /var/run/netbird-default │ dir  │ 60 B │ 10 minutes ago │
╰───┴──────────────────────────┴──────┴──────┴────────────────╯


✦ ~ ❯ ls /var/run/netbird-default/sock
╭───┬───────────────────────────────┬────────┬──────┬────────────────╮
│ # │             name              │  type  │ size │    modified    │
├───┼───────────────────────────────┼────────┼──────┼────────────────┤
│ 0 │ /var/run/netbird-default/sock │ socket │  0 B │ 10 minutes ago │
╰───┴───────────────────────────────┴────────┴──────┴────────────────╯


✦ ~ ❯ NB_DAEMON_ADDR=unix:///var/run/netbird-default/sock ssh student@scir
SSH authentication required.
Please do the SSO login in your browser.
If your browser didn't open automatically, use this URL to log in:

...
student@scir:~$ 
logout

took 14s 
✦ ~ ❯ 
```
...and this is what I'm currently stuck on. Patching this for one used seems simple, but I don't know how to make netbird aware of multiple clients/wrappers.
