From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts: add script for detecting vendored Chromium versions
Date: Thu, 15 Oct 2026 00:34:15 +0000
Message-ID: <559232.rc4277757662@nixpkgs.nixlore.dev>
In-Reply-To: <559232.patch.7210b77fe255@nixpkgs.nixlore.dev>
References: <559232@nixpkgs.nixlore.dev> <559232.patch.7210b77fe255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559232#discussion_r4277757662
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/get-vendored-chromium.py b/maintainers/scripts/get-vendored-chromium.py
> @@ -0,0 +1,187 @@
> [...]
> +    """Takes in a compiled regex, return a callable for extracting data from bytes"""
> +
> +    def search(input: bytes) -> Optional[str]:
> +        needle = regex.search(input)
> +
> +        if needle:
> +            return needle.group(0).decode().replace("/", " ")
> +        else:

nit: 115-116 are redundant in python
