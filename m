From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gviz-api: migrate to pyproject, enable __structuredAttrs, use finalAttrs
Date: Sat, 13 Jun 2026 16:52:25 +0000
Message-ID: <530391.rc3408279618@nixpkgs.nixlore.dev>
In-Reply-To: <530391.patch.b4c1054ae81f@nixpkgs.nixlore.dev>
References: <530391@nixpkgs.nixlore.dev> <530391.patch.b4c1054ae81f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530391#discussion_r3408279618
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gviz-api/default.nix b/pkgs/development/python-modules/gviz-api/default.nix
> @@ -2,26 +2,30 @@
> [...]
> +  __structuredAttrs = true;
>  
>    src = fetchPypi {
> -    inherit pname version;
> -    format = "wheel";
> -    sha256 = "a05055fed8c279f34f4b496eace7648c7fe9c1b06851e8a36e748541f1adbb05";
> +    inherit (finalAttrs) pname version;
> +    sha256 = "sha256-hGaS3YzHMiT8MbGOQVib2TThzAUJDGV2r0tLJsLnG5A=";

```suggestion
    hash = "sha256-hGaS3YzHMiT8MbGOQVib2TThzAUJDGV2r0tLJsLnG5A=";
```
