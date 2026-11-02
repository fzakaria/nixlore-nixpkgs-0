From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Test driver doctests
Date: Mon, 02 Nov 2026 15:10:23 +0000
Message-ID: <581841.rc4444012408@nixpkgs.nixlore.dev>
In-Reply-To: <581841.rc4437358590@nixpkgs.nixlore.dev>
References: <581841@nixpkgs.nixlore.dev> <581841.rc4437358590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581841#discussion_r4444012408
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

Well, but aren't we assuming this already in `get_unit_property()`? Like yeah, indeed `systemctl show *.socket --property=Id` has newlines, but this would break already.

I'm not sure how to properly deal with this tbh since the output doesn't necessarily give us a hint which property maps to which unit. I.e. `systemctl show *.socket --property=AllowIsolate` doesn't make sense at all since you have no way of knowing which setting maps to which .socket unit and I'd argue that this is the case for 99% of the things from `systemctl show`.

Since that's already broken I'd propose we just throw a different kind of error when having a non-zero amount of lines returned in get_unit_property.

Doesn't have to happen in this PR though, since that's not a newly introduced regression.

> ExecStart/ExecStartEx: it seems like we can't assume that newlines are always properly masked here

Do you have a reproducer? Because that's another case where we're already having a fixed assumption in our code.

Anyways, this proposal was based on my earlier comment where I misread how the data is being used, so this proposal doesn't make any sense anymore.

To discuss: how to deal with get_unit_property in the future.
Other than that, we're good and can merge IMHO.
