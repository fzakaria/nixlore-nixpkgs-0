From: "ushitora-anqou" <ushitora-anqou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minikube: set libvirt to LD_LIBRARY_PATH to avoid 'Failed to open libvirt.so.0' error
Date: Thu, 16 Jul 2026 14:11:58 +0000
Message-ID: <515059.rc3596182911@nixpkgs.nixlore.dev>
In-Reply-To: <515059.rc3582373932@nixpkgs.nixlore.dev>
References: <515059@nixpkgs.nixlore.dev> <515059.rc3582373932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515059#discussion_r3596182911
X-GitHub-Login: ushitora-anqou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minikube/package.nix b/pkgs/by-name/mi/minikube/package.nix
> @@ -71,7 +71,10 @@ buildGoModule (finalAttrs: {
>  
>      installBin out/minikube
>  
> -    wrapProgram $out/bin/minikube --set MINIKUBE_WANTUPDATENOTIFICATION false
> +    wrapProgram $out/bin/minikube --set MINIKUBE_WANTUPDATENOTIFICATION false \
> +      --prefix LD_LIBRARY_PATH : ${

@afh Thanks for your feedback! It sounds reasonable to me. I've updated my code, so please take a look.
