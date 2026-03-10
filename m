From: "anki-code" <anki-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.20.0 -> 0.22.6
Date: Tue, 10 Mar 2026 18:47:18 +0000
Message-ID: <497851.rc2913757434@nixpkgs.nixlore.dev>
In-Reply-To: <497851.rc2901936154@nixpkgs.nixlore.dev>
References: <497851@nixpkgs.nixlore.dev> <497851.rc2901936154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497851#discussion_r2913757434
X-GitHub-Login: anki-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
> @@ -79,9 +79,13 @@ buildPythonPackage rec {
>      "test_man_completion"
>      "test_vc_get_branch"
>  
> +    # fails on python 3.13+
> +    "test_on_command_not_found_replacement"

@SamLukeYes try with https://github.com/xonsh/xonsh/releases/tag/0.22.7

Note. Install `util-linux` to have `col`. In nix docker I did it like:
```xsh
# to fix tests/test_man.py::test_man_completion[man-exp1] - FileNotFoundError: [Errno 2] No such file or directory: 'col'
nix profile add --extra-experimental-features nix-command --extra-experimental-features flakes 'nixpkgs#util-linux'

```
