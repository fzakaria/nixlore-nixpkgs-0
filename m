From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pretix: drop the dead pretix-web socket unit, tighten /run/pretix
Date: Fri, 11 Sep 2026 12:46:27 +0000
Message-ID: <562280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562280
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`systemd.sockets.pretix-web` is declared unconditionally with a hardcoded `SocketUser = "nginx"`:

https://github.com/NixOS/nixpkgs/blob/165516796fd9/nixos/modules/services/web-apps/pretix.nix#L599-L602

```nix
    systemd.sockets.pretix-web.socketConfig = {
      ListenStream = "/run/pretix/pretix.sock";
      SocketUser = "nginx";
    };
```

Two problems follow from that.

### 1. With `nginx.enable = false` the unit can never start

There is no `nginx` user, so systemd cannot apply `SocketUser`. On a host serving pretix with Caddy instead:

```console
$ systemctl status pretix-web.socket
○ pretix-web.socket
     Loaded: loaded (/etc/systemd/system/pretix-web.socket; linked; preset: ignored)
     Active: inactive (dead)
   Triggers: ● pretix-web.service
     Listen: /run/pretix/pretix.sock (Stream)

$ id nginx
id: ‘nginx’: no such user
```

### 2. It is redundant whether or not nginx is enabled

`pretix-web` is `wantedBy = [ "multi-user.target" ]`, and its `ExecStart` passes `--bind unix:/run/pretix/pretix.sock`, so gunicorn creates and owns the socket itself rather than inheriting one through `LISTEN_FDS`. nginx reaches it as an ordinary upstream client (`upstreams.pretix.servers."unix:/run/pretix/pretix.sock"`). Nothing consumes the socket unit.

So the socket in use is always the one gunicorn made, and gunicorn chmods its unix sockets to `0777` with no option to change that. `RuntimeDirectory = "pretix"` is left at the default `0755`, so nothing gates it:

```console
$ ls -ld /run/pretix /run/pretix/pretix.sock
drwxr-xr-x 2 pretix pretix 60 Sep 11 11:52 /run/pretix
srwxrwxrwx 1 pretix pretix  0 Sep 11 11:52 /run/pretix/pretix.sock
```

Any local account can then talk to pretix directly, bypassing the webserver and whatever the deployment configures there. It can also set `X-Forwarded-For` freely, which pretix trusts when `trust_x_forwarded_for` is on — that header feeds its rate limiting, the geoip and login-security checks, the address quoted in login alert mails, the captcha signing salt, and the `ip_address` sent to Stripe:

```console
$ id -un
someuser
$ curl -o /dev/null -w '%{http_code}\n' --unix-socket /run/pretix/pretix.sock \
    -H 'Host: tickets.example' -H 'X-Forwarded-For: 203.0.113.99' \
    http://localhost/healthcheck/
200
```

### The change

Remove the socket unit and set `RuntimeDirectoryMode = "0750"`, mirroring the `StateDirectoryMode = "0750"` already set a few lines above. nginx keeps access through `SupplementaryGroups = [ "pretix" ]`, which the module already grants when `nginx.enable` is set.

Fixing the socket unit instead would mean switching gunicorn to real socket activation (`--bind fd://`), a larger behavioural change with no benefit here.

Present since the module was added in b05a529f0a0e.

## Things done

Verified by evaluating the module both ways on x86_64-linux:

- `nginx.enable = false` → `RuntimeDirectoryMode = "0750"`, `systemd.sockets.pretix-web` gone.
- `nginx.domain` set (so `nginx.enable` defaults on) → nginx still gets `SupplementaryGroups = [ "pretix" ]` and the unchanged `unix:/run/pretix/pretix.sock` upstream, so it still reaches the socket through the group at `0750`.

`nixosTests.pretix` has **not** been run yet and is the check that matters here — it sets `nginx.domain = "tickets.local"` and does `curl --fail http://tickets.local` end to end through nginx to the socket, which is exactly the path this touches. Marking the PR as draft until that has run.

- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (`nixosTests.pretix`, pending)
- [x] Built on platform(s): x86_64-linux (module evaluation, as above)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/562280
base-commit: 33855aedc6501716679ca2aa0d9f259a0bc71625
