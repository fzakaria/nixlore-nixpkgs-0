From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs-lib/pythonVars: add support for imports and lib.mkRaw
Date: Mon, 22 Sep 2025 21:54:25 +0000
Message-ID: <444053.rc2370387901@nixpkgs.nixlore.dev>
In-Reply-To: <444053.patch.b7cdcad8952f@nixpkgs.nixlore.dev>
References: <444053@nixpkgs.nixlore.dev> <444053.patch.b7cdcad8952f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444053#discussion_r2370387901
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
> @@ -358,6 +358,37 @@ have a predefined type and string generator already declared under
> [...]
> +    `mkRaw pythonCode`
> +
> +    :   Outputs the given string as raw Python code
> +
> +    `_imports`
> +
> +    `_imports` is a special value you can set to specify additional modules to be
> +    imported on top of the file.

about this design/naming it `_import` I am not a 100% sure if this is a good idea.
Is this something we would want to pass via?
```
format = pkgs.formats.pythonVars { imports = [pkgs.python312Packages.ttp] };
```

this also does not feel perfectly right, but having this as "special-top-level" definition feels more like a workaround.
