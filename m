From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Vscode 1.110
Date: Wed, 04 Mar 2026 21:43:43 +0000
Message-ID: <496708.rc2886289799@nixpkgs.nixlore.dev>
In-Reply-To: <496708.patch.1ac2f8781f65@nixpkgs.nixlore.dev>
References: <496708@nixpkgs.nixlore.dev> <496708.patch.1ac2f8781f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496708#discussion_r2886289799
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -36,20 +35,25 @@ let
> [...]
>    # This is important for the extension ecosystem.
> -  version = "1.109.5";
> +  version = "1.110";
> +
> +  # The download URL uses X.Y.Z format even when the GitHub release tag is X.Y
> +  # (e.g. tag "1.110" → download path "1.110.0")
> +  downloadVersion =
> +    if builtins.length (lib.splitVersion version) < 3 then "${version}.0" else version;

Version-padding logic here is correct for `X.Y` → `X.Y.0`, but Nixpkgs has helpers for normalizing version components (e.g., padding to 3 parts) that can be clearer and handle edge cases more uniformly. Consider using a standard library helper to improve readability/consistency with other packages.
```suggestion
  downloadVersion = lib.versions.pad 3 version;
```
