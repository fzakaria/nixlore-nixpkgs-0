From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] z13ctl: init at 1.1.6
Date: Thu, 07 May 2026 06:16:34 +0000
Message-ID: <517531.rc3199250407@nixpkgs.nixlore.dev>
In-Reply-To: <517531.patch.6889d0f828d1@nixpkgs.nixlore.dev>
References: <517531@nixpkgs.nixlore.dev> <517531.patch.6889d0f828d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517531#discussion_r3199250407
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z1/z13ctl/package.nix b/pkgs/by-name/z1/z13ctl/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  vendorHash = "sha256-ftkcianIR36PNAoMOVuk4lUr7goWUcHhjyNseUraJU0=";
> +
> +  subPackages = [ "." ];
> +
> +  __structuredAttrs = true;
> +
> +  meta = with lib; {

```suggestion
  meta = {
    description = "Utility for ASUS ROG Flow Z13 (2025)";
    homepage = "https://github.com/dahui/z13ctl";
    license = lib.licenses.asl20;
    platforms = lib.platforms.linux;
    mainProgram = "z13ctl";
    maintainers = with lib.maintainers; [ badheuristic ];
  };
```

[According to what someone said on one of my PRs,](https://github.com/NixOS/nixpkgs/pull/511553#discussion_r3107632586) it is prefered to removed `with lib;` at the top of the meta field and add it individually.
