From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Use full path to mount(8) when remounting FUSE fs
Date: Thu, 04 Sep 2025 09:43:54 +0000
Message-ID: <438670.c3252844914@nixpkgs.nixlore.dev>
In-Reply-To: <438670@nixpkgs.nixlore.dev>
References: <438670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438670#issuecomment-3252844914
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wouldn't a _.mount_ unit as a user or system unit work better for your use-case

@benaryorg @dsg22 Be aware that mount-units, in contrast to normal service units, cannot be retried an systemd does not want to add that:

https://github.com/systemd/systemd/issues/4468#issuecomment-334833958

So mount units are not really suitable to build reliable code around network file systems that can naturally fail, and thus need reliable retries.
