From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode 1.109.2 -> 1.109.4
Date: Tue, 17 Feb 2026 17:25:27 +0000
Message-ID: <491445.rc2818178612@nixpkgs.nixlore.dev>
In-Reply-To: <491445.patch.ae5cdc92466c@nixpkgs.nixlore.dev>
References: <491445@nixpkgs.nixlore.dev> <491445.patch.ae5cdc92466c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491445#discussion_r2818178612
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/update-vscode.sh b/pkgs/applications/editors/vscode/update-vscode.sh
> @@ -24,3 +39,8 @@ done
>  
>  rev=$(curl --fail --silent https://api.github.com/repos/Microsoft/vscode/git/ref/tags/$latestVersion | jq --raw-output .object.sha)

The value of `latestVersion` comes from a remote GitHub API response and is then interpolated unquoted into the `curl` command URL. If an attacker can influence the tag name in the upstream repository (e.g. via a compromised repo or malicious tag), they can embed shell metacharacters or command substitutions in the tag name so that running this script executes arbitrary commands in the maintainer’s environment. To mitigate this, ensure `latestVersion` is strictly validated to a safe pattern (e.g. digits and dots only) and is always safely quoted when used in shell commands that construct URLs.
