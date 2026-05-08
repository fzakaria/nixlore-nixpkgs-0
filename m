From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gwenhywfar,libchipcard,aqbanking: migrate to by-name, add updateScript
Date: Fri, 08 May 2026 10:31:23 +0000
Message-ID: <517721.rc3208065859@nixpkgs.nixlore.dev>
In-Reply-To: <517721.patch.7eed9ff15da6@nixpkgs.nixlore.dev>
References: <517721@nixpkgs.nixlore.dev> <517721.patch.7eed9ff15da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517721#discussion_r3208065859
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aq/aqbanking/package.nix b/pkgs/by-name/aq/aqbanking/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      downloads=$(curl -s "$url" | pcre2grep -o 'attachments/download/\d+/aqbanking-\d+\.\d+\.\d+\.tar\.gz')
> +
> +      # Use version sort (-V) to find the highest version number
> +      latest_version=$(echo "$downloads" | pcre2grep -o '\d+\.\d+\.\d+' | sort -V | tail -n 1)
> +
> +      # Grab the exact download path for that specific highest version
> +      latest_download=$(echo "$downloads" | grep "aqbanking-$latest_version\.tar\.gz" | head -n 1)
> +      latest_release_id=$(echo "$latest_download" | cut -d'/' -f3)

```suggestion
      latest_release_id=$(echo "$latest_download" | cut -d/ -f3)
```
