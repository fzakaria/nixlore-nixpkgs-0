From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {docs,pkgs}: add required ids for documentation nodes
Date: Sun, 04 Oct 2026 12:16:44 +0000
Message-ID: <570128.rc4177519421@nixpkgs.nixlore.dev>
In-Reply-To: <570128.patch.09e0ae43ef8f@nixpkgs.nixlore.dev>
References: <570128@nixpkgs.nixlore.dev> <570128.patch.09e0ae43ef8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570128#discussion_r4177519421
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manual.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_manual.py
> @@ -514,12 +503,29 @@ def test_config_id_prefix_fails(tmp_path: Path) -> None:
> [...]
>  
>  
> +def test_config_id_must_be_url_safe(tmp_path: Path) -> None:
> +    for bad in (
> +        {"file": "intro.md"},
> +        {"id": "Intro", "file": "intro.md"},
> +        {"id": "a/b", "file": "intro.md"},
> +        {"id": "", "file": "intro.md"},

Related to the other comments, do we want to check for IDs starting with a hyphen, ending with a hyphen, and starting with a digit?
