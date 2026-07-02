From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyprojectVersionPatchHook: init
Date: Thu, 02 Jul 2026 22:28:04 +0000
Message-ID: <537886.rc3516419130@nixpkgs.nixlore.dev>
In-Reply-To: <537886.patch.ff19be7fd1ab@nixpkgs.nixlore.dev>
References: <537886@nixpkgs.nixlore.dev> <537886.patch.ff19be7fd1ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537886#discussion_r3516419130
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pyproject-version-patch-hook.sh b/pkgs/development/interpreters/python/hooks/pyproject-version-patch-hook.sh
> @@ -0,0 +1,50 @@
> [...]
> +    except NonExistentKey:
> +        continue
> +else:
> +    print('No patchable version specification found in pyproject.toml.')
> +with open('pyproject.toml', 'w') as f:
> +    dump(pyproject, f)
> +EOM
> +)

inlining the python code does not make it more maintainable, since it now requires an editor with nested treesitter and lsp support. Also, you can't just throw ruff/ty at it any more. That is why we have the .sh/.py dualism.
