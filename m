From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mmengine: don't test coverage
Date: Mon, 17 Nov 2025 23:02:48 +0000
Message-ID: <462382.c3544212918@nixpkgs.nixlore.dev>
In-Reply-To: <462382@nixpkgs.nixlore.dev>
References: <462382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462382#issuecomment-3544212918
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Are the segfaults here or in a dependency
>
> The mmengine package's pytestCheckPhase segfaults on x86_64-linux.

The top of the stack says:
```sh
mmengine>   File "/nix/store/0gw5m8k1rsmqapajv1kl1ym07asyyg32-python3.12-pyarrow-20.0.0/lib/python3.12/site-packages/pyarrow/__init__.py", line 61 in <module>
```
Which says [`import pyarrow.lib as _lib`](https://github.com/apache/arrow/blob/398fc5af853ad51a8ab7dc70257b290880b71768/python/pyarrow/__init__.py#L61C1-L62C1)
