From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: 1.109.5 -> 1.111
Date: Mon, 09 Mar 2026 15:57:13 +0000
Message-ID: <498274.rc2906351264@nixpkgs.nixlore.dev>
In-Reply-To: <498274.patch.675c577797e9@nixpkgs.nixlore.dev>
References: <498274@nixpkgs.nixlore.dev> <498274.patch.675c577797e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498274#discussion_r2906351264
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -36,20 +35,25 @@ let
> [...]
>    # This is important for the extension ecosystem.
> -  version = "1.109.5";
> +  version = "1.111.0";
> +
> +  # The update server (update.code.visualstudio.com) expects the version path
> +  # segment in X.Y.Z form, so we normalize X.Y to X.Y.0 (e.g. "1.110" → "1.110.0").
> +  # Upstream GitHub release tags may use X.Y, which is why this normalization is needed.
> +  downloadVersion = lib.versions.pad 3 version;

PR description mentions adding the author as a maintainer for this package, but this change isn’t included in `meta.maintainers` in this PR. Either update `meta.maintainers` accordingly or remove that request from the PR description to avoid confusion about the scope of the change.
