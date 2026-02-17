From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode 1.109.2 -> 1.109.4
Date: Tue, 17 Feb 2026 17:25:26 +0000
Message-ID: <491445.rc2818178579@nixpkgs.nixlore.dev>
In-Reply-To: <491445.patch.ae5cdc92466c@nixpkgs.nixlore.dev>
References: <491445@nixpkgs.nixlore.dev> <491445.patch.ae5cdc92466c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491445#discussion_r2818178579
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/update-vscode.sh b/pkgs/applications/editors/vscode/update-vscode.sh
> @@ -1,14 +1,29 @@
> [...]
>  #!nix-shell -i bash -p bash curl gawk gnugrep gnused jq nix nix-prefetch nix-prefetch-scripts common-updater-scripts
>  
> +# Script to automatically fetch latest vscode
> +
>  set -eou pipefail
>  
> -latestVersion=$(curl --fail --silent https://api.github.com/repos/Microsoft/vscode/releases | jq --raw-output 'map(select(.prerelease==false)) | .[].tag_name' | sort -V | tail -n1)
> +version=""

The manual version override is initialized to an empty string but cannot be set without modifying the script. Consider accepting the version as a command-line argument (e.g., `version="$1"`) to allow users to run `./update-vscode.sh 1.109.4`. This pattern is used in other update scripts in this repository (see pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/update.sh line 19) and would make the manual override feature more practical.
```suggestion
version="${1:-}"
```
