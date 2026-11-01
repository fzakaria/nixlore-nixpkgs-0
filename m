From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Test driver doctests
Date: Sun, 01 Nov 2026 21:10:24 +0000
Message-ID: <581841.rc4437358590@nixpkgs.nixlore.dev>
In-Reply-To: <581841.patch.ad8d8b2dd6bd@nixpkgs.nixlore.dev>
References: <581841@nixpkgs.nixlore.dev> <581841.patch.ad8d8b2dd6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581841#discussion_r4437358590
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -179,6 +179,32 @@ def make_command(args: list) -> str:
> [...]
> +    >>> parse_systemctl_property("") is None
> +    True
> +    >>> parse_systemctl_property("no property") is None
> +    True
> +    """
> +    match = re.match(r"^([^=]+)=(.*)$", line)
> +    if match is None:
> +        return None

(not a request for change, just a thought / proposal) Each call-site of this asserts on match being not None, I kinda wonder if we should already throw here and

``` python
try:
   ...
except AssertionError as e:
   raise ... from e
```

whenever we need to change the message.
