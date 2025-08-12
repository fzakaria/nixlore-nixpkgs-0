From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: 0.6.18 -> 0.6.22
Date: Tue, 12 Aug 2025 15:07:51 +0000
Message-ID: <433087.rc2270210214@nixpkgs.nixlore.dev>
In-Reply-To: <433087.rc2269934546@nixpkgs.nixlore.dev>
References: <433087@nixpkgs.nixlore.dev> <433087.rc2269934546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433087#discussion_r2270210214
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/update.sh b/pkgs/by-name/op/open-webui/update.sh
> @@ -14,9 +14,23 @@ tmpdir=$(mktemp -d)
> [...]
> +
> +# Update the pyodide version if necessary
> +current_pyodide_version=$(nix eval --raw -f . open-webui.frontend.pyodideVersion)
> +if [ "$current_pyodide_version" < "$pyodide_version" ]; then
> +  update-source-version open-webui.frontend "${pyodide_version}" --file="$path" --version-key=pyodideVersion --source-key=pyodide
> +fi
> +
>  rm -rf $tmpdir

Fixed in latest commit
