From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Sat, 04 Jul 2026 09:40:37 +0000
Message-ID: <515744.rc3522940919@nixpkgs.nixlore.dev>
In-Reply-To: <515744.patch.e3f7692799e8@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev> <515744.patch.e3f7692799e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#discussion_r3522940919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/comfyui-frontend-package/default.nix b/pkgs/development/python-modules/comfyui-frontend-package/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  sourceProvenance = [ lib.sourceTypes.binaryPrebuilt ];
> +
> +  meta = {
> +    description = "Frontend assets for ComfyUI";
> +    homepage = "https://github.com/Comfy-Org/ComfyUI_frontend";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ caniko ];
> +  };

```suggestion

  meta = {
    description = "Frontend assets for ComfyUI";
    homepage = "https://github.com/Comfy-Org/ComfyUI_frontend";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ caniko ];
		# The frontend is fetched as a prebuilt PyPI sdist. Building from source
		# is tracked as a follow-up (see nixpkgs#441841).
		sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
```

Also it is lib.sourceTypes.binaryNativeCode
