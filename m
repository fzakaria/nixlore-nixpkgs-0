From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs-lib/pythonVars: add support for imports and lib.mkRaw
Date: Mon, 22 Sep 2025 22:30:14 +0000
Message-ID: <444053.rc2370446235@nixpkgs.nixlore.dev>
In-Reply-To: <444053.rc2370387901@nixpkgs.nixlore.dev>
References: <444053@nixpkgs.nixlore.dev> <444053.rc2370387901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444053#discussion_r2370446235
X-GitHub-Login: h7x4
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

Would it be sufficient to add something like `enableImports` and/or `importsKeyword` to the format settings, so that people can either toggle them on and off (where if it is off, then `_imports` is regarded as any other key), or customize whether the key is called `_imports`, `__imports` or something else?

I doubt there is going to be many downstream configs using a python variable named `_imports`, but just in case?
