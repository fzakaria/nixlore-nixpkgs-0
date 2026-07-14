From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minikube: set libvirt to LD_LIBRARY_PATH to avoid 'Failed to open libvirt.so.0' error
Date: Tue, 14 Jul 2026 20:24:03 +0000
Message-ID: <515059.rc3582373932@nixpkgs.nixlore.dev>
In-Reply-To: <515059.patch.c43f9cfcf941@nixpkgs.nixlore.dev>
References: <515059@nixpkgs.nixlore.dev> <515059.patch.c43f9cfcf941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515059#discussion_r3582373932
X-GitHub-Login: afh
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

Thanks for updating this PR, @ushitora-anqou, much appreciated 💯 

While testing this PR I ran into the following issue, since the libvirt programs aren't included in my user's nix profile:
```
Exiting due to PROVIDER_KVM2_NOT_FOUND: The 'kvm2' provider was not found: exec: "virsh": executable file not found in $PATH
```

I was able to fix this with the following change to this PR:
```suggestion
      --prefix PATH : ${
        lib.makeBinPath (lib.optionals stdenv.hostPlatform.isLinux [ libvirt ])
      } \
      --prefix LD_LIBRARY_PATH : ${
```

What are your thoughts on this?
