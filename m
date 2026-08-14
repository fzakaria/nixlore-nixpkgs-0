From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-hub: init at 2.12.2
Date: Fri, 14 Aug 2026 18:51:38 +0000
Message-ID: <524225.rc3786396595@nixpkgs.nixlore.dev>
In-Reply-To: <524225.patch.a89bc30a9c73@nixpkgs.nixlore.dev>
References: <524225@nixpkgs.nixlore.dev> <524225.patch.a89bc30a9c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524225#discussion_r3786396595
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-hub/update.sh b/pkgs/by-name/an/antigravity-hub/update.sh
> @@ -0,0 +1,110 @@
> [...]
> +    fi
> +
> +    local ver
> +    ver=$(echo "$yaml_data" | yq '. | .version')
> +    local url
> +    url=$(echo "$yaml_data" | yq '.files[] | select(.url == "https://*") | .url')
> +    local exec_id
> +    exec_id=$(echo "$url" | sed -E 's|.*/[0-9.]+-([0-9]+)/.*|\1|')

Previous: https://github.com/NixOS/nixpkgs/pull/524225#discussion_r3786394992

---

So then, this is very probably a bug because both entries match `https://*`, `$url` becomes 2 lines. `sed` extracts the ID twice, and so `exec_id` contain a newline

```
exec_id length: 2
exec_id value: '6512087774658560
6512087774658560'
```

And so when `x64_URL="${DOWNLOAD_BASE_URL}/${TARGET_VERSION}-${TARGET_EXEC_ID}/..."` is evaluated, the newline breaks the url


```suggestion
    local url
    url=$(echo "$yaml_data" | yq '.files[0].url')
    local exec_id
    exec_id=$(echo "$url" | sed -E 's|.*/[0-9.]+-([0-9]+)/.*|\1|' | head -n 1)
```

I'm not sure this is optimal since there is https://github.com/NixOS/nixpkgs/pull/524225#discussion_r3786361330, but at least it fixes it
