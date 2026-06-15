From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.ms-python.vscode-python-envs: switch to platform specific binaries
Date: Mon, 15 Jun 2026 15:10:14 +0000
Message-ID: <527062.rc3414527520@nixpkgs.nixlore.dev>
In-Reply-To: <527062.rc3407141697@nixpkgs.nixlore.dev>
References: <527062@nixpkgs.nixlore.dev> <527062.rc3407141697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527062#discussion_r3414527520
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix b/pkgs/applications/editors/vscode/extensions/ms-python.vscode-python-envs/default.nix
> @@ -1,23 +1,53 @@
> [...]
> +    // sources.${stdenvNoCC.hostPlatform.system}
> +      or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
>  
>    meta = {
>      description = "Provides a unified python environment experience";
>      downloadPage = "https://marketplace.visualstudio.com/items?itemName=ms-python.vscode-python-envs";
>      homepage = "https://github.com/microsoft/vscode-python-environments";
> +    changelog = "https://marketplace.visualstudio.com/items/ms-python.vscode-python-envs/changelog";

Although upstream does not make GitHub Release for every version they published to Marketplace, upstream does produce changelog in GitHub Release page: https://github.com/microsoft/vscode-python-environments/releases/tag/v1.34.0

which make this line

```suggestion
    changelog = "https://github.com/microsoft/vscode-python-environments/releases/tag/v${finalAttrs.version}";
```
and some neccesary transformation
https://github.com/NixOS/nixpkgs/blob/c30d3456ec51e510e957adc1e87a1ce645e01bd8/pkgs/applications/editors/vscode/extensions/amazonwebservices.amazon-q-vscode/default.nix#L6
