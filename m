From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Fri, 10 Oct 2025 17:21:25 +0000
Message-ID: <450602.rc2421333316@nixpkgs.nixlore.dev>
In-Reply-To: <450602.rc2420190014@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.rc2420190014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2421333316
X-GitHub-Login: MattSturgeon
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

I'd personally be tempted to add some additional info to the comment:

```
test_dot_graphs:
AssertionError: Lists differ: ['', '', ''] != ['graph {\n', 'label="new_parse"\n', '}\n']
```

Not critical, but I usually find it helpful to record why a test is disabled and how it was failing.
