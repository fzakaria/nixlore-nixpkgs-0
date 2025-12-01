From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugwarrior: migrate to by-name
Date: Mon, 01 Dec 2025 17:31:58 +0000
Message-ID: <466887.rc2578003030@nixpkgs.nixlore.dev>
In-Reply-To: <466887.patch.bf1e253c1922@nixpkgs.nixlore.dev>
References: <466887@nixpkgs.nixlore.dev> <466887.patch.bf1e253c1922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466887#discussion_r2578003030
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bugwarrior/package.nix b/pkgs/by-name/bu/bugwarrior/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    python3Packages.jinja2
> +    python3Packages.pycurl
> +    python3Packages.dogpile-cache
> +    python3Packages.lockfile
> +    python3Packages.click
> +    python3Packages.pyxdg
> +    python3Packages.jira
> +    python3Packages.pydantic

`tomli` is a backport of Python 3.11's `tomllib` and should only be included for Python versions < 3.11. Consider making this conditional:
```nix
dependencies = [
  # ... other dependencies
] ++ lib.optionals (python3Packages.pythonOlder "3.11") [
  python3Packages.tomli
];
```
This follows the pattern used in other packages in the repository (e.g., `pkgs/by-name/gc/gcovr/package.nix`).
```suggestion
    python3Packages.pydantic
  ] ++ lib.optionals (python3Packages.pythonOlder "3.11") [
```
