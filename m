From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protontricks: migrate to by-name layout and modernize Python packaging
Date: Tue, 11 Nov 2025 16:13:28 +0000
Message-ID: <460697.rc2514825704@nixpkgs.nixlore.dev>
In-Reply-To: <460697.patch.9123d09890e1@nixpkgs.nixlore.dev>
References: <460697@nixpkgs.nixlore.dev> <460697.patch.9123d09890e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460697#discussion_r2514825704
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protontricks/package.nix b/pkgs/by-name/pr/protontricks/package.nix
> @@ -76,12 +76,12 @@ buildPythonApplication rec {
> [...]
> -  meta = with lib; {
> +  meta = {
>      description = "Simple wrapper for running Winetricks commands for Proton-enabled games";
>      homepage = "https://github.com/Matoking/protontricks";
> -    changelog = "https://github.com/Matoking/protontricks/blob/${src.tag}/CHANGELOG.md";
> -    license = licenses.gpl3Only;
> -    maintainers = with maintainers; [ kira-bruneau ];
> +    changelog = "https://github.com/Matoking/protontricks/blob/${version}/CHANGELOG.md";

The changelog URL uses `${version}` but should use `${src.tag}` or `${src.rev}` to properly reference the Git tag. Using `${version}` (e.g., '1.13.0') may not match the actual tag format in the repository (e.g., 'v1.13.0').
```suggestion
    changelog = "https://github.com/Matoking/protontricks/blob/${src.tag}/CHANGELOG.md";
```
