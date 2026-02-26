From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Thu, 26 Feb 2026 15:00:41 +0000
Message-ID: <463029.rc2859531037@nixpkgs.nixlore.dev>
In-Reply-To: <463029.rc2858219463@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.rc2858219463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2859531037
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/tests/test_nix.py
> @@ -695,11 +695,13 @@ def test_set_profile(mock_run: Mock) -> None:
>  
>  
>  @patch(get_qualified_name(n.run_wrapper, n), autospec=True)
> +@patch(get_qualified_name(n.run_wrapper_bg, n))

Hmm ok. Added `Popen(["echo"])` and `p.communicate(timeout=1)` as suggested. I did not add `try...finally` yet - do you really think that'd be worth it?
