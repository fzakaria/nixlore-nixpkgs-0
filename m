From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Thu, 30 Oct 2025 00:21:46 +0000
Message-ID: <456702.rc2476058595@nixpkgs.nixlore.dev>
In-Reply-To: <456702@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#discussion_r2476058595
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deadlock-modmanager/package.nix b/pkgs/by-name/de/deadlock-modmanager/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    # Install web assets
> +    if [ -d "dist" ]; then
> +      mkdir -p $out/share/${pname}
> +      cp -r dist $out/share/${pname}/
> +      echo "Installed dist directory"
> +    else
> +      echo "Warning: dist directory not found"
> +    fi

```suggestion
    mkdir -p $out/share/deadlock-modmanager
    cp -r dist $out/share/deadlock-modmanager/
```
we most likely want to fail here if it does not exist
