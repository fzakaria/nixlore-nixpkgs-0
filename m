From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nuclear: add upstream patch to fix py314 support
Date: Thu, 14 May 2026 11:56:11 +0000
Message-ID: <517519.r4289678383@nixpkgs.nixlore.dev>
In-Reply-To: <517519@nixpkgs.nixlore.dev>
References: <517519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517519#pullrequestreview-4289678383
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `python3{13,14}Packages.nuclear` build on `x86_64-linux`
- Verified basic functionality of the `nuke` binary on `x86_64-linux` using an example `nukefile.py`:

```python
from nuclear import nuke, logger

class Config:
    pass

config, sh = nuke.init(Config)

def greet():
    sh(f"echo Hey!", print_stdout=True)

if __name__ == '__main__':
    nuke.run()
```

```shell
❯ nuke greet
[2026-05-14 13:55:34] INFO  Calling function: greet
Hey!
```

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
