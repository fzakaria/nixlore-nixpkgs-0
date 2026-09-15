From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph: 0.2.102 -> 0.3.10
Date: Tue, 15 Sep 2026 16:30:40 +0000
Message-ID: <563563.c5684044213@nixpkgs.nixlore.dev>
In-Reply-To: <563563@nixpkgs.nixlore.dev>
References: <563563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563563#issuecomment-5684044213
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> geph5 vpn on
Error: could not reach the geph manager — is it running? start it with `sudo geph5 manager`
> sudo geph5 manager
INFO geph5::platform: geph manager listening for clients path=/run/geph/control.sock
WARN geph5::manager: query engine failed to start; broker queries unavailable err=engine service user: creating geph5-daemon service user: useradd --system --no-create-home --shell /usr/sbin/nologin geph5-daemon failed
```
geph5-client still works, but geph5 doesn't play nice with NixOS: useradd fails since /etc/passwd is read-only here.
Do we need to handle the existing geph NixOS module as well?
