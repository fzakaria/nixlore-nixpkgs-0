From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/sshguard: fix, various improvements, add nixos tests
Date: Fri, 08 May 2026 20:55:59 +0000
Message-ID: <453278.c4409789265@nixpkgs.nixlore.dev>
In-Reply-To: <453278@nixpkgs.nixlore.dev>
References: <453278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453278#issuecomment-4409789265
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I had time again to play around with your fixed module. Two issues:

1. `nft` does not play well with `PrivateUsers`. I had to disable this, because else I get 
```
Operation not permitted (you must be root)
netlink: Error: cache initialization failed: Operation not permitted
```
To be fair, it took me a while to find this issue as `nft` inside `sshguard`s backend is called with stdout and stderr piped to `/dev/null` :-/

2. The `Slice` systemd option seems to need to end in `.slice`, else I get
```
/etc/systemd/system/sshguard.service:44: Failed to load slice unit system-sshguard, ignoring: Unit name system-sshguard is not valid
```
