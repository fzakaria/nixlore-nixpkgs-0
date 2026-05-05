From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fuse3: {3.17.4 -> 3.18.2, modernize}
Date: Tue, 05 May 2026 16:07:35 +0000
Message-ID: <516786.rc3189902784@nixpkgs.nixlore.dev>
In-Reply-To: <516786.patch.c7c2309c84a1@nixpkgs.nixlore.dev>
References: <516786@nixpkgs.nixlore.dev> <516786.patch.c7c2309c84a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516786#discussion_r3189902784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -20,22 +20,25 @@
> [...]
>    pname = "fuse";
>    inherit version;
>  
>    src = fetchFromGitHub {
>      owner = "libfuse";
>      repo = "libfuse";
> -    rev = "${pname}-${version}";
> +    tag = "${finalAttrs.pname}-${version}";

```suggestion
    tag = "fuse-${finalAttrs.version}";
```
Using pname here can only break.
