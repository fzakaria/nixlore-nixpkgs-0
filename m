From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore-evolution: init at 3.7.0
Date: Mon, 19 Jan 2026 10:18:13 +0000
Message-ID: <478650.rc2704125968@nixpkgs.nixlore.dev>
In-Reply-To: <478650.patch.6f9dccc89ff8@nixpkgs.nixlore.dev>
References: <478650@nixpkgs.nixlore.dev> <478650.patch.6f9dccc89ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478650#discussion_r2704125968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
> @@ -0,0 +1,245 @@
> [...]
> +    if [ -f "$meta" ]; then
> +      new="$out/share/metainfo/org.musescore.MuseScoreEvolution.appdata.xml"
> +      mv "$meta" "$new"
> +      sed -i \
> +        -e 's|<id>org\.musescore\.MuseScore</id>|<id>org.musescore.MuseScoreEvolution</id>|' \
> +        -e 's|mscore\.desktop|mscore-evo.desktop|' \
> +        "$new"
> +    fi

```suggestion
    new="$out/share/metainfo/org.musescore.MuseScoreEvolution.appdata.xml"
    mv "$meta" "$new"
    sed -i \
      -e 's|<id>org\.musescore\.MuseScore</id>|<id>org.musescore.MuseScoreEvolution</id>|' \
      -e 's|mscore\.desktop|mscore-evo.desktop|' \
      "$new"
```
Can we use substituteInPlace as much as possible?
