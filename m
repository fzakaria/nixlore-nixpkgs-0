From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luxtorpeda: init at 76.2.0
Date: Tue, 31 Mar 2026 13:54:42 +0000
Message-ID: <504250.rc3016088882@nixpkgs.nixlore.dev>
In-Reply-To: <504250@nixpkgs.nixlore.dev>
References: <504250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504250#discussion_r3016088882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luxtorpeda-bin/package.nix b/pkgs/by-name/lu/luxtorpeda-bin/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +      --replace-fail "Luxtorpeda" "${steamDisplayName}"
> +  '';
> +
> +  passthru.updateScript = writeScript "update-luxtorpeda" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell -i bash -p curl jq common-updater-scripts
> +    repo="https://api.github.com/repos/luxtorpeda-dev/luxtorpeda/releases"
> +    version="$(curl -sL "$repo" | jq 'map(select(.prerelease == false)) | .[0].tag_name' --raw-output | sed 's/^v//')"

```suggestion
    version="$(curl -sL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/luxtorpeda-dev/luxtorpeda/releases" | jq 'map(select(.prerelease == false)) | .[0].tag_name' --raw-output | sed 's/^v//')"
```
