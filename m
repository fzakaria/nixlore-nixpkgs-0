From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.pyrate-limiter_2: init at 2.10.0
Date: Mon, 09 Feb 2026 10:07:34 +0000
Message-ID: <488243.rc2781738917@nixpkgs.nixlore.dev>
In-Reply-To: <488243.rc2779670534@nixpkgs.nixlore.dev>
References: <488243@nixpkgs.nixlore.dev> <488243.rc2779670534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488243#discussion_r2781738917
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrate-limiter_2/default.nix b/pkgs/development/python-modules/pyrate-limiter_2/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-CPusPeyTS+QyWiMHsU0ii9ZxPuizsqv0wQy3uicrDw0=";
> +  };
> +
> +  nativeBuildInputs = [ poetry-core ];
> +
> +  pythonImportsCheck = [ "pyrate_limiter" ];
> +
> +  # The only consumer of this is Lutris (via python-moddb), and it requires 2.x,

> Did you not want to change that module in this PR as well?
> 
> https://github.com/NixOS/nixpkgs/blob/0e04b37b26a7a7f6245155840b8bcb3f20dadbff/pkgs/development/python-modules/moddb/default.nix#L25

If I understand you correctly, then I intentionally don't modify moddb, from the same reason as discussed above - basically if there are 2 conflicting versions of the same package, the whole python package set should use only one of them, and pinning versions in many packages can be avoided.

As for the comment itself, it is actually a bit incorrect. As can be observed in the PR, there are several consumers of this new `pyrate-limiter_2` attribute, so I removed the comment.
