From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temporal: Add versionCheckHook
Date: Mon, 10 Nov 2025 12:31:37 +0000
Message-ID: <459270.c3511351554@nixpkgs.nixlore.dev>
In-Reply-To: <459270@nixpkgs.nixlore.dev>
References: <459270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459270#issuecomment-3511351554
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried running `nixpkgs-review-gha` myself:

```
temporal> Did not find version 1.29.1 in the output of the command /nix/store/86aav6c9fn0q6wcmf8a7xw7ypsy50mkd-temporal-1.29.1/bin/temporal-server --version
temporal> panic: open /etc/protocols: operation not permitted
temporal> 
temporal> goroutine 1 [running]:
temporal> modernc.org/libc/honnef.co/go/netdb.init.0()
temporal>       modernc.org/libc@v1.55.3/honnef.co/go/netdb/netdb.go:700 +0x5b8
```

I have no idea why this is a thing on Darwin. Edit: I found #438457.
