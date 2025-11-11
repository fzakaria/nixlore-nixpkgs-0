From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shader-slang: 2025.21.1 -> 2025.22, add test for creating executables
Date: Tue, 11 Nov 2025 23:17:08 +0000
Message-ID: <460184.c3519089016@nixpkgs.nixlore.dev>
In-Reply-To: <460184@nixpkgs.nixlore.dev>
References: <460184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460184#issuecomment-3519089016
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it's darwin related but might just be that nixpkgs-review expects a directory instead of a binary as output.

You're right, I've reproduced it on linux as well. `stdevn`'s setup hook does `source "$pkg"` if output is a single file but it cannot do that if it's binary. That explains the `source` in this part
```
[...]stdenv-darwin/setup: line 855: source: [...]
```

I've changed the test to produce empty output. This should now build and activate correctly.
