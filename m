From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Test driver doctests
Date: Mon, 02 Nov 2026 08:28:52 +0000
Message-ID: <581841.rc4440236966@nixpkgs.nixlore.dev>
In-Reply-To: <581841.rc4437358590@nixpkgs.nixlore.dev>
References: <581841@nixpkgs.nixlore.dev> <581841.rc4437358590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581841#discussion_r4440236966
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

what's the best action here... document these cases in the per-line-parsing function so anyone who gets the same thought learns about htis?
