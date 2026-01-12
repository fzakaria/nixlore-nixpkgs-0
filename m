From: "oenu" <oenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: 1.107.1 -> 1.108.0
Date: Mon, 12 Jan 2026 16:09:22 +0000
Message-ID: <478946.rc2682945156@nixpkgs.nixlore.dev>
In-Reply-To: <478946.patch.3330ad41bd25@nixpkgs.nixlore.dev>
References: <478946@nixpkgs.nixlore.dev> <478946.patch.3330ad41bd25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478946#discussion_r2682945156
X-GitHub-Login: oenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/update-vscode.sh b/pkgs/applications/editors/vscode/update-vscode.sh
> @@ -3,7 +3,7 @@
>  
>  set -eou pipefail
>  
> -latestVersion=$(curl --fail --silent https://api.github.com/repos/Microsoft/vscode/releases/latest | jq --raw-output .tag_name)
> +latestVersion=$(curl --fail --silent https://api.github.com/repos/Microsoft/vscode/releases | jq --raw-output 'map(select(.prerelease==false)) | .[].tag_name' | sort -V | tail -n1)

Nice, I like this change
