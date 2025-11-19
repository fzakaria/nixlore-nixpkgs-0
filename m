From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity: 1.11.3-6583016683339776 -> 1.11.3
Date: Wed, 19 Nov 2025 12:29:21 +0000
Message-ID: <463071.rc2541808605@nixpkgs.nixlore.dev>
In-Reply-To: <463071.patch.2af8e4624a92@nixpkgs.nixlore.dev>
References: <463071@nixpkgs.nixlore.dev> <463071.patch.2af8e4624a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463071#discussion_r2541808605
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity/update.sh b/pkgs/by-name/an/antigravity/update.sh
> @@ -23,7 +23,7 @@ linux_x86_64_url=$(
>  # Extract version and check for update
>  version=$(
>    printf '%s\n' "$linux_x86_64_url" \
> -    | sed -n 's#.*/stable/\([^/]*\)/linux-x64/Antigravity.tar.gz#\1#p'
> +    | sed -n 's#.*/stable/\([^/]*\)-\([0-9]*\)/linux-x64/Antigravity.tar.gz#\1#p'

```suggestion
    | sed -n 's#.*/stable/\([^-]*\)-[0-9]*/linux-x64/Antigravity.tar.gz#\1#p'
```

no need to capture build number + updating early break from `/` to `-`
