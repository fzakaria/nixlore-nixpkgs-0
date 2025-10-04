From: "tie-ling" <tie-ling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/rtorrent: dump core
Date: Sat, 04 Oct 2025 09:22:24 +0000
Message-ID: <445186.c3368064692@nixpkgs.nixlore.dev>
In-Reply-To: <445186@nixpkgs.nixlore.dev>
References: <445186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445186#issuecomment-3368064692
X-GitHub-Login: tie-ling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This module works for me, so I assume it is something in your setup.

No, it works despite the coredump.  Only chown command as shipped in rtorrent.rc fails.
```
#schedule = scgi_group,0,0,"execute.nothrow=chown,\":rtorrent\",(cfg.rpcsock)"
```

I commented out this line with lib.mkForce, and rpcsock still works.
