From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvz-portable{,-unwrapped}: init at 0.1.19
Date: Wed, 18 Mar 2026 21:51:14 +0000
Message-ID: <491173.rc2956444153@nixpkgs.nixlore.dev>
In-Reply-To: <491173.patch.d47fd282f8c5@nixpkgs.nixlore.dev>
References: <491173@nixpkgs.nixlore.dev> <491173.patch.d47fd282f8c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491173#discussion_r2956444153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pvz-portable/package.nix b/pkgs/by-name/pv/pvz-portable/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  paths = [
> +    finalAttrs.passthru.unwrapped
> +    finalAttrs.passthru.assets
> +  ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  postBuild = "wrapProgram $out/bin/pvz-portable --add-flags -resdir=${phome}";

```suggestion
  postBuild = ''
    wrapProgram $out/bin/pvz-portable --add-flags -resdir=$out/share/pvz-portable
  '';
```
