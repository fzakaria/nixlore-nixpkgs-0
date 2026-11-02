From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn: fails to use systemd-ask-password
Date: Mon, 02 Nov 2026 15:49:14 +0000
Message-ID: <582202.c6581503676@nixpkgs.nixlore.dev>
In-Reply-To: <582202@nixpkgs.nixlore.dev>
References: <582202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582202#issuecomment-6581503676
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, after using `systemdLibs` instead of `systemd`, the OpenVPN source code cannot find `systemd-ask-password`, as confirmed by the build log
```
nix log .#openvpn 2>&1 | grep -i -C 3 'systemd-ask-password'
checking for ifconfig... no
checking for route... no
checking for ip... no
checking for systemd-ask-password... no
checking for netstat... no
checking for git... no
checking for windmc... no
```
I’ll try to fix this and submit a PR soon.
