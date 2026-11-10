From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.botocore: use certifi for the CA bundle
Date: Tue, 10 Nov 2026 17:53:01 +0000
Message-ID: <576583.c6774909265@nixpkgs.nixlore.dev>
In-Reply-To: <576583@nixpkgs.nixlore.dev>
References: <576583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576583#issuecomment-6774909265
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why would we not use what botocore does upstream, i.e., rely on certifi?

I'm not too familiar with botocore, but it looks like this is the fallback path when `certifi` is not used.

And I'm not entirely sure, because Python packaging in Nixpkgs is sometimes weird, but it looks like (without any other python environmental leakiness) `certifi` wouldn't be used by default

```
 $ git rev-parse HEAD
f4a03c008967841f2a0b3cb7c436fc6fc31671f6
 $ nix-store --query --requisites $(\nix-build --no-out-link --attr python3Packages.botocore) | grep -i certifi
```

So to properly handle this, I *assume* `botocore` would need to be fixed to make use of `certifi`.

And relatedly, I think if relying on `certifi` is the way forward (which I would say it probably should be, for the shared implementation) the fallback path probably should be dropped or made to fail.

* * *

Unrelated to the specific fix... Whatever is done, this is ***not an appropriate way to patch this***. It is terribly misguided and absolutely wild.

If/whenever upstream decides to re-order or add classes to that file, the added `where` would be attached to some other random class leading to... literally who knows what.

@zimbatm, I know you know better than that regarding how to properly write Nixpkgs changes. Please critically self-review changes you send while thinking about the contributors and maintainers that will need to *continue maintaining* the packages.
