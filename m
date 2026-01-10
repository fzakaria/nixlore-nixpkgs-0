From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: init at 1.5.314
Date: Sat, 10 Jan 2026 13:21:00 +0000
Message-ID: <477797.c3732747270@nixpkgs.nixlore.dev>
In-Reply-To: <477797@nixpkgs.nixlore.dev>
References: <477797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477797#issuecomment-3732747270
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some patching might be necessary. When I run the executable I get:
> 
> ```
> bash: ./results/netgen-vlsi-x86_64-linux/bin/netgen: /bin/bash: bad interpreter: No such file or directory
> ```

That's weird:

```
gonsolo nixpkgs:nix build .#netgen-vlsi
gonsolo nixpkgs:./result/bin/netgen -batch
Netgen 1.5.314 compiled on Sat Jan 10 10:55:32 UTC 2026
Warning: netgen command 'format' use fully-qualified name '::netgen::format'
Warning: netgen command 'global' use fully-qualified name '::netgen::global'
```

Without ```-batch``` it opens a window. No error here.

~Do you have an idea why we get different result?~

I added wrapProgram. It should work now.
