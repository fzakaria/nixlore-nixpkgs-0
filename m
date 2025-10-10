From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Fri, 10 Oct 2025 13:27:02 +0000
Message-ID: <450602.rc2420190014@nixpkgs.nixlore.dev>
In-Reply-To: <450602.patch.2f901e22b67f@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.patch.2f901e22b67f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2420190014
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix
> @@ -1,26 +1,56 @@
> [...]
> +  preCheck = ''
> +    # https://github.com/NixOS/nixpkgs/issues/255262#issuecomment-1721265871
> +    rm -r tree_sitter
> +  '';
> +
> +  disabledTests = [
> +    # test fails in nix sandbox
> +    "test_dot_graphs"

I assume this is for the sandbox on Darwin, as on Linux it builds fine without disabling this test (even when it was disabled the first time).
If you can, please check if Darwin requires disabling this and either remove it or make it Darwin specific.
