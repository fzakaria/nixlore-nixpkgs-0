From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commit-lsp: init at 0.2.1
Date: Fri, 31 Oct 2025 05:16:13 +0000
Message-ID: <457061.rc2480187669@nixpkgs.nixlore.dev>
In-Reply-To: <457061.patch.0fd14cf34cde@nixpkgs.nixlore.dev>
References: <457061@nixpkgs.nixlore.dev> <457061.patch.0fd14cf34cde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457061#discussion_r2480187669
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commit-lsp/package.nix b/pkgs/by-name/co/commit-lsp/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "LSP Server for providing linting and autocompletion inside of git commit messages";
> +    homepage = "https://github.com/texel-sensei/commit-lsp";
> +    changelog = "https://github.com/texel-sensei/commit-lsp/blob/${finalAttrs.src.tag}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/texel-sensei/commit-lsp/blob/v${finalAttrs.version}/CHANGELOG.md";
```


I suggest avoiding the use of `finalAttrs.src` for `meta.changelog`.
If a package is overridden with a different `src` structure, the reference might fail, potentially causing the following error:

```console
> nix eval .#pname.meta.changelog
...
       error: cannot coerce null to a string: null
```

ref: `https://github.com/NixOS/nixpkgs/pull/423741#discussion_r2194999365`
