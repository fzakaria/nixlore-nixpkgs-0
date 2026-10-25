From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wassima: use cacert bundle instead of vendored CA list
Date: Sun, 25 Oct 2026 18:30:41 +0000
Message-ID: <578891.c6401499356@nixpkgs.nixlore.dev>
In-Reply-To: <578891@nixpkgs.nixlore.dev>
References: <578891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578891#issuecomment-6401499356
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So what's the point of embedding cacert in the first place?

I'm not sure, maybe ping someone from upstream? [Here's the shim](https://github.com/irgolic/nix-cacert-harness/blob/main/shims/python3Packages.wassima.nix) that reproduces the vulnerable behavior before the change and fixed behavior after it. Simplified version:

```python
import urllib.request
import wassima
ctx = wassima.create_default_ssl_context()
with urllib.request.urlopen(sys.argv[1], context=ctx) as r:
    print("status", r.status)
```

Unfurl the collapsed "Output of harness: python3Packages.wassima" bit under the "Test" heading in the OP to see the run results.
