From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore-evolution: init at 3.7.0
Date: Mon, 19 Jan 2026 10:16:39 +0000
Message-ID: <478650.rc2704120695@nixpkgs.nixlore.dev>
In-Reply-To: <478650.patch.6f9dccc89ff8@nixpkgs.nixlore.dev>
References: <478650@nixpkgs.nixlore.dev> <478650.patch.6f9dccc89ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478650#discussion_r2704120695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
> @@ -0,0 +1,245 @@
> [...]
> +    # 4) Rename MIME XML and point icons to the new names
> +    if [ -f "$out/share/mime/packages/musescore.xml" ]; then
> +      mv "$out/share/mime/packages/musescore.xml" "$out/share/mime/packages/musescore-evo.xml"
> +      sed -i \
> +        -e 's|<icon>application-x-musescore\(\+xml\)\?</icon>|<icon>application-x-musescore-evo\1</icon>|g' \
> +        -e 's|<icon>musescore</icon>|<icon>mscore-evo</icon>|g' \
> +        "$out/share/mime/packages/musescore-evo.xml"
> +    fi

```suggestion
    mv "$out/share/mime/packages/musescore.xml" "$out/share/mime/packages/musescore-evo.xml"
    sed -i \
      -e 's|<icon>application-x-musescore\(\+xml\)\?</icon>|<icon>application-x-musescore-evo\1</icon>|g' \
      -e 's|<icon>musescore</icon>|<icon>mscore-evo</icon>|g' \
      "$out/share/mime/packages/musescore-evo.xml"
```
