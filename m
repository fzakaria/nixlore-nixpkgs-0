From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: add CPE information
Date: Fri, 20 Nov 2026 17:19:17 +0000
Message-ID: <590922.rc4645502110@nixpkgs.nixlore.dev>
In-Reply-To: <590922.patch.21876fbd3174@nixpkgs.nixlore.dev>
References: <590922@nixpkgs.nixlore.dev> <590922.patch.21876fbd3174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590922#discussion_r4645502110
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -492,6 +492,11 @@ buildPythonPackage (finalAttrs: {
>      changelog = "https://github.com/gradio-app/gradio/releases/tag/${finalAttrs.src.tag}";
>      description = "Python library for easily interacting with trained machine learning models";
>      license = lib.licenses.asl20;
> +    identifiers.cpeParts = {
> +      vendor = "gradio_project";
> +      product = "gradio";
> +      target_sw = "python";
> +    };

```suggestion
    identifiers.cpeParts = lib.cpeFullVersionWithVendor "gradio_project" finalAttrs.version // {
      target_sw = "python";
    };
```
