From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Test driver doctests
Date: Mon, 02 Nov 2026 08:23:27 +0000
Message-ID: <581841.rc4440196446@nixpkgs.nixlore.dev>
In-Reply-To: <581841.rc4437358590@nixpkgs.nixlore.dev>
References: <581841@nixpkgs.nixlore.dev> <581841.rc4437358590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581841#discussion_r4440196446
X-GitHub-Login: tfc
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

Looking at examples of `systemctl show` output, i hoped we could do something like this if `foo=bar` lines can always be expected, as this would simplify the call sites.

however, i asked claude to find examples where we can't assume the output format:

- all calls end with an empty line (easy to filter anyway)
- Glob patterns: when someone runs `systemctl show bla-*.socket`, we get all units that match printed. With empty lines inbetween and also repetitive key-values.
- ExecStart/ExecStartEx: it seems like we can't assume that newlines are always properly masked here

As soon as we have more than 2 callsites for the dissection of the keyvalue lines, it might make more sense to create a more generic function that allows for more ignorance on the callsite. At this point it does not seem worth it just yet.
