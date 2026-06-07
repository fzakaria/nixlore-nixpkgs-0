From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/aria2: Allow openPorts to be used even when service disabled
Date: Sun, 07 Jun 2026 10:58:40 +0000
Message-ID: <439746.c4642285316@nixpkgs.nixlore.dev>
In-Reply-To: <439746@nixpkgs.nixlore.dev>
References: <439746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439746#issuecomment-4642285316
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure I understand the purpose of this PR, so you want to enable people to set
```
services.aria2.enable = false;
services.aria2.openPorts = true;
```
but couldn't they do
```
networking.firewall.allowedUDPPortRanges = config.services.aria2.settings.listen-port;
```
instead?
