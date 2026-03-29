From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compress-pptx: init at 1.3.1
Date: Sun, 29 Mar 2026 16:52:38 +0000
Message-ID: <496652.rc3006456821@nixpkgs.nixlore.dev>
In-Reply-To: <496652.patch.a670cfb10050@nixpkgs.nixlore.dev>
References: <496652@nixpkgs.nixlore.dev> <496652.patch.a670cfb10050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496652#discussion_r3006456821
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compress-pptx/package.nix b/pkgs/by-name/co/compress-pptx/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    imagemagick
> +  ];
> +
> +  # Better with a patch or just submit an upstream PR?
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'uv_build>=0.8.14,<0.9.0' 'uv_build>=0.8.14,<1.0.0'
> +  '';

```suggestion
  '';
  
  pythonImportsCheck = [ ... ];
  
  nativeCheckInputs = [
    pytestCheckHook
    versionCheckHook
  ];
```
