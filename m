From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark{,-frontend}: 1.2.1 -> 1.2.3
Date: Fri, 01 May 2026 18:12:50 +0000
Message-ID: <515487.c4360858914@nixpkgs.nixlore.dev>
In-Reply-To: <515487@nixpkgs.nixlore.dev>
References: <515487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515487#issuecomment-4360858914
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it's a nixpkgs issue:

```
> machine # [   26.247539] shelfmark[1287]:     except TypeError, ValueError:
> machine # [   26.251354] shelfmark[1287]:            ^^^^^^^^^^^^^^^^^^^^^
> machine # [   26.254210] shelfmark[1287]: SyntaxError: multiple exception types must be parenthesized
```

That's [PEP 758 syntax](https://peps.python.org/pep-0758/), which requires Python 3.14. If you look back in the logs, we're using Python 3.13.

https://github.com/calibrain/shelfmark/commit/3a3a3ce449756994fb5d2bbd80a6cac14dc67b56

IMO that should have been a semver breaking change, and bump to 2.0.0, not a patch bump 😞
