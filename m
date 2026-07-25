From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrocket: 23.09 -> 24.12
Date: Sat, 25 Jul 2026 15:19:57 +0000
Message-ID: <534150.rc3650408503@nixpkgs.nixlore.dev>
In-Reply-To: <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
References: <534150@nixpkgs.nixlore.dev> <534150.patch.6704a346c053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534150#discussion_r3650408503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrocket/package.nix b/pkgs/by-name/op/openrocket/package.nix
> @@ -2,58 +2,65 @@
> [...]
>  
> -    makeWrapper ${jdk}/bin/java $out/bin/openrocket \
> -        --add-flags "-jar $out/share/openrocket/OpenRocket.jar"
> +    makeWrapper ${lib.getExe jdk17} $out/bin/openrocket \
> +        --add-flags "-jar $out/share/openrocket/OpenRocket-${finalAttrs.version}.jar"
>  
>      runHook postInstall
>    '';

```suggestion
  '';

  __darwinAllowLocalNetworking = true;
```
