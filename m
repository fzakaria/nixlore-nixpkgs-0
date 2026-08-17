From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flame: init at 2.4.0, add NixOS module
Date: Mon, 17 Aug 2026 16:23:57 +0000
Message-ID: <551448.rc3797185703@nixpkgs.nixlore.dev>
In-Reply-To: <551448.patch.9cdfa12a6387@nixpkgs.nixlore.dev>
References: <551448@nixpkgs.nixlore.dev> <551448.patch.9cdfa12a6387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551448#discussion_r3797185703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flame/package.nix b/pkgs/by-name/fl/flame/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/lib/flame
> +    cp -r . $out/lib/flame
> +    mkdir -p $out/lib/flame/public
> +    cp -r client/build/. $out/lib/flame/public
> +    rm -rf $out/lib/flame/client
> +    mkdir -p $out/lib/flame/data
> +    mkdir -p $out/bin

```suggestion
    mkdir -p $out/bin $out/lib/flame/{data,public}
    cp -r . $out/lib/flame
    cp -r client/build/. $out/lib/flame/public
    rm -r $out/lib/flame/client
```
