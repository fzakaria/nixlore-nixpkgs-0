From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: fix update script
Date: Sun, 03 Aug 2025 19:24:03 +0000
Message-ID: <430720.rc2250103041@nixpkgs.nixlore.dev>
In-Reply-To: <430720.patch.6784591591db@nixpkgs.nixlore.dev>
References: <430720@nixpkgs.nixlore.dev> <430720.patch.6784591591db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430720#discussion_r2250103041
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/update-script.sh b/pkgs/applications/networking/cluster/k3s/update-script.sh
> @@ -76,15 +76,16 @@ EOF
>  mv chart-versions.nix.update chart-versions.nix
>  
>  # Concatenate all sha256sums, one entry per line
> -SHA256_HASHES="$(curl -L "https://github.com/k3s-io/k3s/releases/download/v${K3S_VERSION}/sha256sum-amd64.txt")
> -    \n$(curl -L "https://github.com/k3s-io/k3s/releases/download/v${K3S_VERSION}/sha256sum-arm64.txt")
> -    \n$(curl -L "https://github.com/k3s-io/k3s/releases/download/v${K3S_VERSION}/sha256sum-arm.txt")"
> +SHA256_HASHES="\

```suggestion
SHA256_HASHES="\
```
The text file was not being properly generated, it was including "extra spaces" and "\n".
