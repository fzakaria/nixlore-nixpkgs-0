From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: 3.19 -> 3.21
Date: Wed, 25 Mar 2026 14:50:28 +0000
Message-ID: <502793.c4127227523@nixpkgs.nixlore.dev>
In-Reply-To: <502793@nixpkgs.nixlore.dev>
References: <502793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502793#issuecomment-4127227523
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It certainly doesn't look to me like it gets quoted on Nix 2.34.1:

https://github.com/NixOS/nix/blob/26842787496f2293c676fb36db38dacfd63497e0/src/libstore/unix/build/linux-derivation-builder.cc#L430

That code doesn't change often either, from the looks of it.

Do you get the same result for the following command?

```
% nix --extra-experimental-features nix-command config show sandbox-build-dir
/build
```

If that value has quotes, is it maybe mistakenly quoted in your nix.conf?
