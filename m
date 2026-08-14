From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-hub: init at 2.12.2
Date: Fri, 14 Aug 2026 18:46:27 +0000
Message-ID: <524225.rc3786361330@nixpkgs.nixlore.dev>
In-Reply-To: <524225.patch.a89bc30a9c73@nixpkgs.nixlore.dev>
References: <524225@nixpkgs.nixlore.dev> <524225.patch.a89bc30a9c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524225#discussion_r3786361330
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-hub/update.sh b/pkgs/by-name/an/antigravity-hub/update.sh
> @@ -0,0 +1,110 @@
> [...]
> +
> +    if [[ -z "$ver" || -z "$exec_id" ]]; then
> +        echo "Error: Failed to parse version or execution ID from $manifest_url" >&2
> +        exit 1
> +    fi
> +
> +    echo "$ver" "$exec_id"
> +}

couldn't it be something way simpler akin to

```sh
    resolve_platform() {
      local manifest_url="${MANIFEST_BASE_URL}/latest-$1-linux.yml"
      curl -sfL "$manifest_url" | yq eval '.version + " " + .files[0].url' -
    }
```
