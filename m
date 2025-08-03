From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: fix update script
Date: Sun, 03 Aug 2025 20:02:51 +0000
Message-ID: <430720.rc2250114511@nixpkgs.nixlore.dev>
In-Reply-To: <430720.rc2250103844@nixpkgs.nixlore.dev>
References: <430720@nixpkgs.nixlore.dev> <430720.rc2250103844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430720#discussion_r2250114511
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/update-script.sh b/pkgs/applications/networking/cluster/k3s/update-script.sh
> @@ -76,15 +76,16 @@ EOF
> [...]
> +$(curl -L "https://github.com/k3s-io/k3s/releases/download/v${K3S_VERSION}/k3s-images.txt" | sha256sum | cut -d' ' -f1)  k3s-images.txt"
>  
>  # Get all airgap images files associated with this release
>  IMAGES_ARCHIVES=$(curl "https://api.github.com/repos/k3s-io/k3s/releases/tags/v${K3S_VERSION}" | \
>      # Filter the assets so that only zstd archives and text files that have "images" in their name remain
> -    jq -r '.assets[] | select(.name | contains("images")) |
> -        select(.content_type == "application/zstd" or .content_type == "text/plain; charset=utf-8") |
> +    jq -r '.assets[] | select(.name | (contains("images") and (endswith(".tar.zst") or endswith("k3s-images.txt")))) |

I like this, the update script should have very little expectations about how assets are organized. Relying only on the asset name is good, maybe the update script now doesn't break when assets are changed next time.
