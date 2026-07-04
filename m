From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iredis: 1.15.2 -> 1.16.1
Date: Sat, 04 Jul 2026 07:12:07 +0000
Message-ID: <537349.rc3522759213@nixpkgs.nixlore.dev>
In-Reply-To: <537349.patch.6cc3d60de204@nixpkgs.nixlore.dev>
References: <537349@nixpkgs.nixlore.dev> <537349.patch.6cc3d60de204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537349#discussion_r3522759213
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/iredis/package.nix b/pkgs/by-name/ir/iredis/package.nix
> @@ -1,34 +1,31 @@
> [...]
>  
> -  postPatch = ''
> -    substituteInPlace pyproject.toml \
> -      --replace-fail 'packaging = "^23.0"' 'packaging = "*"' \
> -      --replace-fail 'wcwidth = "0.1.9"' 'wcwidth = "*"' \
> -      --replace-fail 'redis = "^5.0.0"' 'redis = "*"'
> -  '';
> +  pythonRelaxDeps = [ "packaging" ];

```suggestion
  pythonRelaxDeps = [
    "packaging"
    "redis"
  ];
```
redis will be updated to 8.0 soon. #525406
