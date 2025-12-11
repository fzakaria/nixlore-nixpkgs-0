From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: improve IPv6 support
Date: Thu, 11 Dec 2025 10:22:25 +0000
Message-ID: <469709.rc2610022886@nixpkgs.nixlore.dev>
In-Reply-To: <469709.rc2610015644@nixpkgs.nixlore.dev>
References: <469709@nixpkgs.nixlore.dev> <469709.rc2610015644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469709#discussion_r2610022886
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_process.py
> @@ -93,6 +93,29 @@ def test_run(mock_run: Any) -> None:
> [...]
> +            "'some flags'",
> +        ],
> +        check=True,
> +        text=True,
> +        errors="surrogateescape",
> +        env=None,
> +        input=None,
> +    )

BTW, maybe we should have some unit tests for the `ssh_host()` method instead. This test is good to ensure that the code is working with process, but the `ssh_host()` test could cover all cases.
