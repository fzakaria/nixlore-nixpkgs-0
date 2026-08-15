From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gpu-screen-recorder: add overlayUI option with UI package
Date: Sat, 15 Aug 2026 21:37:09 +0000
Message-ID: <519117.rc3790317268@nixpkgs.nixlore.dev>
In-Reply-To: <519117.patch.437771eb5962@nixpkgs.nixlore.dev>
References: <519117@nixpkgs.nixlore.dev> <519117.patch.437771eb5962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519117#discussion_r3790317268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  postInstall =
> +    let
> +      gpu-screen-recorder-wrapped = gpu-screen-recorder.override {
> +        inherit wrapperDir;
> +      };
> +    in
> +    ''
> +      wrapProgram "$out/bin/${finalAttrs.meta.mainProgram}" \

```suggestion
      wrapProgram "$out/bin/gsr-ui" \
```
That is an anti pattern as any change to mainProgramm will likely break building the package
