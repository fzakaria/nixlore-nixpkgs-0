From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Thu, 26 Feb 2026 10:30:02 +0000
Message-ID: <463029.rc2858219463@nixpkgs.nixlore.dev>
In-Reply-To: <463029.patch.385085d8f016@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.patch.385085d8f016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2858219463
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
> @@ -695,11 +695,13 @@ def test_set_profile(mock_run: Mock) -> None:
>  
>  
>  @patch(get_qualified_name(n.run_wrapper, n), autospec=True)
> +@patch(get_qualified_name(n.run_wrapper_bg, n))

Small nit, but in those tests in particular I would prefer us to keep `autospec=True` and return an actual `Popen` object. The tests in `test_main.py` are fine as it is, but the tests in `test_nix.py` needs to match the original behavior as close as possible.
