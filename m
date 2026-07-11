From: "sokai" <sokai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: allow fwupd-refresh user to refresh metadata via polkit
Date: Sat, 11 Jul 2026 16:43:25 +0000
Message-ID: <526476.c4947802886@nixpkgs.nixlore.dev>
In-Reply-To: <526476@nixpkgs.nixlore.dev>
References: <526476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526476#issuecomment-4947802886
X-GitHub-Login: sokai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤯 Indeed, I _messed up_ a little … **#sry** @K900 

1. I missed the backport (by `nixpkgs-ci` Bot [on Jun 6](#issuecomment-4640020792)) – #528894 – in the _conversation_ above (,somehow)  …
2. I _cleaned_ my flake inputs that updated (_a lot of things_). After that `fwupd-refresh` **is running well**!

```
$ nixos-version
26.05.20260710.8f0500b (Yarara)

$ journalctl -u fwupd-refresh.service -W --no-pager -b
[…]
Jul 11 16:29:13 fwupdmgr[27983]: Downloading…: 100,0%
Jul 11 16:29:13 fwupdmgr[27983]: Authenticating…: 100,0%
Jul 11 16:29:15 fwupdmgr[27983]: Idle…: 100,0%
Jul 11 16:29:15 fwupdmgr[27983]: Successfully downloaded new metadata:
Jul 11 16:29:15 fwupdmgr[27983]:  • 1 device is updatable
Jul 11 16:29:15 fwupdmgr[27983]:  • 0 devices are supported in the enabled remotes (an update has been published)
Jul 11 16:29:15 systemd[1]: fwupd-refresh.service: Deactivated successfully.
```

_#meaculpa_ + KR
