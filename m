From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inventree: 1.2.6 -> 1.3.0
Date: Tue, 28 Apr 2026 14:55:30 +0000
Message-ID: <510271.rc3155091088@nixpkgs.nixlore.dev>
In-Reply-To: <510271.patch.183ac51d1f7d@nixpkgs.nixlore.dev>
References: <510271@nixpkgs.nixlore.dev> <510271.patch.183ac51d1f7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510271#discussion_r3155091088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
> @@ -214,15 +223,18 @@ python3Packages.buildPythonApplication rec {
>  
>        chmod +x $out/lib/${pname}/src/backend/InvenTree/manage.py
>  
> +      INVENTREE_COMMIT_HASH=$(cat $src/commit_hash.txt)
> +      INVENTREE_COMMIT_DATE=$(cat $src/commit_date.txt)
> +
>        makeWrapper $out/lib/${pname}/src/backend/InvenTree/manage.py $out/bin/${pname} \
>          --prefix PYTHONPATH : "${pythonPath}:$out/lib/${pname}/src/backend/InvenTree" \

```suggestion
      makeWrapper $out/lib/inventree/src/backend/InvenTree/manage.py $out/bin/inventree \
        --prefix PYTHONPATH : "${pythonPath}:$out/lib/inventree/src/backend/InvenTree" \
```
