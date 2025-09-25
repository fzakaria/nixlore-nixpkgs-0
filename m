From: "jhoobergs" <jhoobergs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.rust-lang.rust-analyzer: 0.3.2308 -> 0.3.2593
Date: Thu, 25 Sep 2025 12:06:32 +0000
Message-ID: <446008.rc2378864705@nixpkgs.nixlore.dev>
In-Reply-To: <446008.rc2378818759@nixpkgs.nixlore.dev>
References: <446008@nixpkgs.nixlore.dev> <446008.rc2378818759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446008#discussion_r2378864705
X-GitHub-Login: jhoobergs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/update.sh b/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/update.sh
> @@ -21,10 +21,12 @@ if [[ "$(nix-instantiate --eval --strict -E "(builtins.compareVersions \"$req_vs
> [...]
>  
> -extension_ver=$(curl "https://github.com/$owner/$repo/releases/download/$ver/rust-analyzer-linux-x64.vsix" -L |
> +vsix_url="https://github.com/$owner/$repo/releases/download/$ver/rust-analyzer-linux-x64.vsix"
> +extension_ver=$(curl $vsix_url -L |
>      bsdtar -xf - --to-stdout extension/package.json | # Use bsdtar to extract vsix(zip).
>      jq --raw-output '.version')
> -echo -n $extension_ver > version.txt
> +echo $extension_ver > version.txt

Otherwise the ci complained when running the linter. The file has to end in a newline.
