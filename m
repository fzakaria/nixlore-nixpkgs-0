From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: 1.31 -> 1.32
Date: Sat, 19 Sep 2026 12:08:41 +0000
Message-ID: <564776.c5741726187@nixpkgs.nixlore.dev>
In-Reply-To: <564776@nixpkgs.nixlore.dev>
References: <564776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564776#issuecomment-5741726187
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> vm-test-run-bpf> machine # systemd-coredump[599]: Process 595 (bpftrace) of user 0 terminated abnormally with signal 11/SEGV, processing...

nvm, must be a bpftrace bug for that version, updating to 0.27.0 reported a proper error (type not resolved) and it turns out I had... BTF off for this nth config iteration -_-

With the kernel config fixed test passes locally, so I'm curious about the upgrade bot test failure, but it could very well just have run into a time/space limit with the default kernel config so let's just go ahead with this...
@NixOS/nixpkgs-merge-bot merge
