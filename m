From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.ms-python.vscode-python-envs: switch to platform specific binaries
Date: Sat, 13 Jun 2026 01:58:48 +0000
Message-ID: <527062.rc3407141697@nixpkgs.nixlore.dev>
In-Reply-To: <527062.patch.0b28b20a4196@nixpkgs.nixlore.dev>
References: <527062@nixpkgs.nixlore.dev> <527062.patch.0b28b20a4196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527062#discussion_r3407141697
X-GitHub-Login: Zocker1999NET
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

```suggestion
    # extension does not provide changelogs via marketplace
```
Please remove the changelog line as the marketplace does publish no changelog for this extension (the link produces a 404 for me)
