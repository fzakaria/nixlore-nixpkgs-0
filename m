From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jugglinglab: add desktop entry
Date: Sun, 12 Oct 2025 00:11:17 +0000
Message-ID: <444855.rc2423229758@nixpkgs.nixlore.dev>
In-Reply-To: <444855.patch.0e6b17ec94a5@nixpkgs.nixlore.dev>
References: <444855@nixpkgs.nixlore.dev> <444855.patch.0e6b17ec94a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444855#discussion_r2423229758
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jugglinglab/package.nix b/pkgs/by-name/ju/jugglinglab/package.nix
> @@ -34,6 +34,13 @@ maven.buildMavenPackage rec {
>      ./fix-default-maven-plugin-versions.patch
>    ];
>  
> +  # replace bin and icon paths for desktop icon
> +  postPatch = ''
> +    substituteInPlace "bin/packaging/debian/Juggling Lab.desktop" \
> +      --replace-fail "/opt/juggling-lab/bin/Juggling\ Lab" $out/bin/jugglinglab \

the Exec field should ideally not use absolute paths
(it can resolve from PATH)
```suggestion
      --replace-fail "/opt/juggling-lab/bin/Juggling\ Lab" "jugglinglab" \
```
