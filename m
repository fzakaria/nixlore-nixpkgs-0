From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Vscode 1.110
Date: Wed, 04 Mar 2026 21:43:43 +0000
Message-ID: <496708.rc2886289785@nixpkgs.nixlore.dev>
In-Reply-To: <496708.patch.1ac2f8781f65@nixpkgs.nixlore.dev>
References: <496708@nixpkgs.nixlore.dev> <496708.patch.1ac2f8781f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496708#discussion_r2886289785
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -36,20 +35,25 @@ let
> [...]
>  
>    # Please backport all compatible updates to the stable release.
>    # This is important for the extension ecosystem.
> -  version = "1.109.5";
> +  version = "1.110";
> +
> +  # The download URL uses X.Y.Z format even when the GitHub release tag is X.Y
> +  # (e.g. tag "1.110" → download path "1.110.0")

The comment references “GitHub release tag”, but the expression is really normalizing the update.code.visualstudio.com URL path segment derived from `version`. Consider rewording to describe the update server behavior (and optionally mention that GitHub tags may omit `.0`) so the rationale matches the code’s actual usage site.
```suggestion
  # The update server (update.code.visualstudio.com) expects the version path
  # segment in X.Y.Z form, so we normalize X.Y to X.Y.0 (e.g. "1.110" → "1.110.0").
  # Upstream GitHub release tags may use X.Y, which is why this normalization is needed.
```
