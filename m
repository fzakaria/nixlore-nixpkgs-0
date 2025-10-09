From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen-guest-agent: service file has duplicate sections
Date: Thu, 09 Oct 2025 21:08:39 +0000
Message-ID: <450370.c3387495744@nixpkgs.nixlore.dev>
In-Reply-To: <450370@nixpkgs.nixlore.dev>
References: <450370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450370#issuecomment-3387495744
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a bug in the package's postInstall step. The substituteInPlace command is somehow duplicating the content instead of just replacing the path.

Not true:
```
$ nix build -f . xen-guest-agent && cat result/lib/systemd/system/xen-guest-agent.service
[Unit]
Description=Xen guest agent
Conflicts=xe-linux-distribution.service

[Service]
ExecStart=/nix/store/rla7wcrk2az1yg8aq2yc53n45x09vywm-xen-guest-agent-0.4.0-unstable-2024-05-31/bin/xen-guest-agent
Restart=on-failure

[Install]
WantedBy=multi-user.target
```
