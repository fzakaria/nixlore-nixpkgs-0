From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugwarrior: migrate to by-name
Date: Mon, 01 Dec 2025 17:31:57 +0000
Message-ID: <466887.rc2578002990@nixpkgs.nixlore.dev>
In-Reply-To: <466887.patch.bf1e253c1922@nixpkgs.nixlore.dev>
References: <466887@nixpkgs.nixlore.dev> <466887.patch.bf1e253c1922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466887#discussion_r2578002990
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bugwarrior/package.nix b/pkgs/by-name/bu/bugwarrior/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  python3Packages,
> +  fetchPypi,
> +}:
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "bugwarrior";
> +  version = "2.0.0";
> +  format = "pyproject";

The `format = "pyproject"` syntax is outdated. According to the patterns used elsewhere in `pkgs/by-name` for Python packages, you should use `pyproject = true;` instead.
```suggestion
  pyproject = true;
```
