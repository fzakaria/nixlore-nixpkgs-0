From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topydo: modernize Python packaging
Date: Fri, 07 Nov 2025 13:57:50 +0000
Message-ID: <459463.rc2503688963@nixpkgs.nixlore.dev>
In-Reply-To: <459463.patch.1e309fc66db0@nixpkgs.nixlore.dev>
References: <459463@nixpkgs.nixlore.dev> <459463.patch.1e309fc66db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459463#discussion_r2503688963
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/topydo/package.nix b/pkgs/by-name/to/topydo/package.nix
> @@ -36,25 +38,25 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -  meta = with lib; {
> +  meta = {
>      description = "Cli todo application compatible with the todo.txt format";
>      mainProgram = "topydo";
>      homepage = "https://github.com/topydo/topydo";
> -    changelog = "https://github.com/topydo/topydo/blob/${src.rev}/CHANGES.md";
> -    license = licenses.gpl3Plus;
> +    changelog = "https://github.com/topydo/topydo/blob/${version}/CHANGES.md";

Using `${version}` directly in the changelog URL will fail if the version doesn't match the git tag format. The original `${src.rev}` was more reliable as it used the actual fetched revision. Consider using `tag` attribute from the `src` set instead: `${src.tag}` or keep using `${src.rev}` to ensure the URL points to a valid git reference.
```suggestion
    changelog = "https://github.com/topydo/topydo/blob/${src.tag}/CHANGES.md";
```
