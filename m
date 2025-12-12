From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: improve IPv6 support
Date: Fri, 12 Dec 2025 09:22:13 +0000
Message-ID: <469709.rc2613517549@nixpkgs.nixlore.dev>
In-Reply-To: <469709.rc2610015644@nixpkgs.nixlore.dev>
References: <469709@nixpkgs.nixlore.dev> <469709.rc2610015644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469709#discussion_r2613517549
X-GitHub-Login: ungeskriptet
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

I have added a separate unit test for ssh_host(). I've also added tests for none-IPv6 hosts there too. Does it look good to you?
