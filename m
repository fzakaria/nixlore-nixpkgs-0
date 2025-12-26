From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: terragrunt
Date: Fri, 26 Dec 2025 20:16:11 +0000
Message-ID: <472704.c3693321525@nixpkgs.nixlore.dev>
In-Reply-To: <472704@nixpkgs.nixlore.dev>
References: <472704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472704#issuecomment-3693321525
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unblocked myself w/:
> 
> ```
>       nixpkgs.overlays = [
>         (final: prev: {
>           terragrunt = prev.terragrunt.overrideAttrs (oldAttrs: {
>             proxyVendor = true;
>             
>             preBuild = ''
>               (export GOFLAGS="-mod=mod"; make generate-mocks)
>             '';
> 
>             disallowedReferences = [ ];
> 
>             vendorHash = "sha256-cjbVE8b8CKSl7cRkMuHMKcRb/Yj26oLKU3rAdRCBbk0";
>           });
>         })
>       ];
> ```

Thanks! I opened #474420
