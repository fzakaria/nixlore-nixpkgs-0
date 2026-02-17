From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode 1.109.2 -> 1.109.4
Date: Tue, 17 Feb 2026 17:25:27 +0000
Message-ID: <491445.rc2818178597@nixpkgs.nixlore.dev>
In-Reply-To: <491445.patch.ae5cdc92466c@nixpkgs.nixlore.dev>
References: <491445@nixpkgs.nixlore.dev> <491445.patch.ae5cdc92466c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491445#discussion_r2818178597
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/update-vscode.sh b/pkgs/applications/editors/vscode/update-vscode.sh
> @@ -24,3 +39,8 @@ done
>  
>  rev=$(curl --fail --silent https://api.github.com/repos/Microsoft/vscode/git/ref/tags/$latestVersion | jq --raw-output .object.sha)
>  update-source-version vscode $rev --version-key=rev --source-key=vscodeServer.src --ignore-same-version --ignore-same-hash
> +
> +echo ""
> +echo "Update complete! To test the changes:"
> +echo "  1. Close any running VS Code instances"
> +echo "  2. Run: NIXPKGS_ALLOW_UNFREE=1 nix run -f. vscode"

The command shown uses `-f.` which will work but is not the most readable format. Consider using `-f .` (with a space) for better readability. While both forms are functionally equivalent, the spaced version is more conventional and easier to read.
```suggestion
echo "  2. Run: NIXPKGS_ALLOW_UNFREE=1 nix run -f . vscode"
```
