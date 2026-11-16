From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.joblib: 1.5.3 -> 1.6.0
Date: Mon, 16 Nov 2026 13:49:58 +0000
Message-ID: <588941.rc4586557341@nixpkgs.nixlore.dev>
In-Reply-To: <588941.patch.0135387f4a67@nixpkgs.nixlore.dev>
References: <588941@nixpkgs.nixlore.dev> <588941.patch.0135387f4a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588941#discussion_r4586557341
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/joblib/default.nix b/pkgs/development/python-modules/joblib/default.nix
> @@ -26,14 +28,15 @@
> [...]
> +  version = "1.6.0";
>    pyproject = true;
>  
>    src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-hWGjJp5oARBoY/0NbYS7c3vp52MeM6rtP7nOWVNojaM=";
> +    pname = finalAttrs.pname;
> +    version = finalAttrs.version;

```suggestion
     inherit (finalAttrs) pname version;
```
