From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: support/simplify passing build-time flags
Date: Mon, 30 Nov 2026 03:16:55 +0000
Message-ID: <595342.c7267751120@nixpkgs.nixlore.dev>
In-Reply-To: <595342@nixpkgs.nixlore.dev>
References: <595342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595342#issuecomment-7267751120
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix run --impure --expr 'with import ./. {}; let p = python3.override { extraConfigureFlags = [ "--with-hash-algorithm=fnv" ]; self = p; }; in p' '' -- -c 'import sys; print(sys.executable,sys.hash_info.algorithm)'
/nix/store/akpf1n9y2jfnl7b5ksgwwgd7as7jsl6d-python3-3.14.10/bin/python3.14 fnv
```

It would print `siphash13` if this did not reach it. Executable can be compared to the 'normal' built Python to confirm it's looking at the right one; open to any more ergonomic "I want to use the Python I'm building" suggestions
