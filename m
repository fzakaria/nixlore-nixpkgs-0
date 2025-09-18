From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfuck: init at 0.1
Date: Thu, 18 Sep 2025 16:05:20 +0000
Message-ID: <444032.rc2360080553@nixpkgs.nixlore.dev>
In-Reply-To: <444032.patch.99368bc9924e@nixpkgs.nixlore.dev>
References: <444032@nixpkgs.nixlore.dev> <444032.patch.99368bc9924e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444032#discussion_r2360080553
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elfuck/package.nix b/pkgs/by-name/el/elfuck/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp src/elfuck $out/bin
> +  '';
> +
> +  meta = with lib; {

`with` before attrsets (especially `with lib`, **especially** file-wide) was abused to death in the past and is now frowned upon. before lists (like `meta.maintainers`) it's fine
```suggestion
  meta = {
```
