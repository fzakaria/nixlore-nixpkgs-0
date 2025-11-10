From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamback: move to pkgs/by-name and modernize packaging
Date: Mon, 10 Nov 2025 22:04:40 +0000
Message-ID: <460487.rc2512113476@nixpkgs.nixlore.dev>
In-Reply-To: <460487.patch.f859b0fde310@nixpkgs.nixlore.dev>
References: <460487@nixpkgs.nixlore.dev> <460487.patch.f859b0fde310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460487#discussion_r2512113476
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamback/package.nix b/pkgs/by-name/st/steamback/package.nix
> @@ -23,28 +14,29 @@ buildPythonApplication rec {
> [...]
>      setuptools-scm
>      wheel
>    ];
>  
> -  buildInputs = [
> +  buildInputs = with python3Packages; [
>      setuptools
>      pillow

The `pillow` dependency appears in both `buildInputs` and `dependencies` (line 33). Since it's now in `dependencies`, it should be removed from `buildInputs` to avoid duplication. The PR description mentions deduplicating pillow, but it appears to have been added to `dependencies` without removing it from `buildInputs`.
```suggestion

```
