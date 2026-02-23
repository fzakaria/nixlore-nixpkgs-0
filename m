From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autossh-ng: init: autossh without autossh
Date: Mon, 23 Feb 2026 13:15:27 +0000
Message-ID: <490769.c3944728931@nixpkgs.nixlore.dev>
In-Reply-To: <490769@nixpkgs.nixlore.dev>
References: <490769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490769#issuecomment-3944728931
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is working as expected, but I have found one way to break it.

In this setup, `auto` is the machine hidden behind the NAT that creates the autossh tunnel and `middleman` is the server with a known address that `auto` creates the tunnel to. 

TL;DR If `auto` gets disconnected from the network uncleanly (e.g. by taking out the network cable), then stale `sshd` processes are left on `middleman` that keep the ports in-use and never terminate.  This prevents `auto` from re-creating the tunnel when its network comes back.  The solution is to manually kill the sshd processes on `middleman`.

The way to prevent this from happening is to configure `ClientAliveInterval` and `ClientAliveCountMax` on `middleman` mirroring the `ServerAliveInterval` and `ServerAliveCountMax` settings on `auto`:

```
    services.openssh.settings = {
      ClientAliveInterval = 30;
      ClientAliveCountMax = 3;
    };
```

I think this needs to at least be documented to save users a nasty surprise.  Ideally we'd have something like `services.autossh-ng.enableServerRecommendedSettings` that people could use.

---

Step by step scenario:
- `auto` creates the ssh tunnel,
- Check that the ports are bound on `middleman`:
```
middleman # ss -ltpn | grep 32022
LISTEN 0      128        127.0.0.1:32022      0.0.0.0:*    users:(("sshd-session",pid=119694,fd=11))
LISTEN 0      128            [::1]:32022         [::]:*    users:(("sshd-session",pid=119694,fd=10))
```
- Rip the network cable out of `auto`.  This is different from a shutdown because the TCP connection doesn't get terminated.  Packets just stop coming from it.
- Check the ports on `middleman` after a few minutes.  They're still bound:
```
middleman # ss -ltpn | grep 32022
LISTEN 0      128        127.0.0.1:32022      0.0.0.0:*    users:(("sshd-session",pid=119694,fd=11))
LISTEN 0      128            [::1]:32022         [::]:*    users:(("sshd-session",pid=119694,fd=10))
```
- Reconnect the network cable on `auto`.  Check the ports on `middleman` again:
```
middleman # ss -ltpn | grep 32022
LISTEN 0      128        127.0.0.1:32022      0.0.0.0:*    users:(("sshd-session",pid=119694,fd=11))
LISTEN 0      128            [::1]:32022         [::]:*    users:(("sshd-session",pid=119694,fd=10))
```
- Ssh connections don't work through the tunnel now.  I assume this is because the ssh tunnel got closed on `auto` when it saw its network go away.  It's probably now trying to recreate the tunnel, but can't because the ports are already in use on `middleman`.
- Kill the ssh process keeping the ports bound on `middleman` and wait for the tunnel to be re-established.
```
middleman # kill 119694
middleman # ss -ltpn | grep 32022
middleman # ss -ltpn | grep 32022
middleman # ss -ltpn | grep 32022
LISTEN 0      128        127.0.0.1:32022      0.0.0.0:*    users:(("sshd-session",pid=120314,fd=11))
LISTEN 0      128            [::1]:32022         [::]:*    users:(("sshd-session",pid=120314,fd=10))
```
- Ssh connections through the tunnel work again.
