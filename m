From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifstate: add docs
Date: Sun, 14 Sep 2025 17:57:28 +0000
Message-ID: <442958.rc2347468790@nixpkgs.nixlore.dev>
In-Reply-To: <442958.patch.0b7f8d45c684@nixpkgs.nixlore.dev>
References: <442958@nixpkgs.nixlore.dev> <442958.patch.0b7f8d45c684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442958#discussion_r2347468790
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/if/ifstate/package.nix b/pkgs/by-name/if/ifstate/package.nix
> @@ -12,18 +15,45 @@
> [...]
> +    buildPhase = ''
> +      # git-revision-date requires a git repository
> +      # privacy and social plugin require internet
> +      ${lib.getExe yq} -y 'del(.plugins[] | select((type == "object" and (has("git-revision-date-localized") or has("social"))) or (type == "string" and . == "privacy")))' mkdocs.yaml > mkdocs.new.yaml
> +      mv mkdocs{.new,}.yaml
> +      mkdir -p $out
> +      mkdocs build -d $out
> +    '';

```suggestion
    postPatch = ''
      # git-revision-date requires a git repository
      # privacy and social plugin require internet
      yq -y 'del(.plugins[] | select((type == "object" and (has("git-revision-date-localized") or has("social"))) or (type == "string" and . == "privacy")))' mkdocs.yaml > mkdocs.new.yaml
      mv mkdocs{.new,}.yaml
    '';
    
    buildPhase = ''
      mkdir -p $out
      mkdocs build -d $out
    '';
```
yq should be in nativeBuildInputs
