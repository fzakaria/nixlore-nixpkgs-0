From: "FiloSottile" <FiloSottile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] age: 1.2.1 -> 1.3.1, modernize
Date: Sun, 28 Dec 2025 09:40:55 +0000
Message-ID: <474666.rc2649590859@nixpkgs.nixlore.dev>
In-Reply-To: <474666.rc2649518980@nixpkgs.nixlore.dev>
References: <474666@nixpkgs.nixlore.dev> <474666.rc2649518980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474666#discussion_r2649590859
X-GitHub-Login: FiloSottile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age/package.nix b/pkgs/by-name/ag/age/package.nix
> @@ -12,44 +13,42 @@
> [...]
> +    hash = "sha256-ToKLdLVi4tqWa3iXLLTYbjyYJv/QUun5ysEeVuiEni4=";
>    };
>  
> -  vendorHash = "sha256-ilRLEV7qOBZbqzg2XQi4kt0JAb/1ftT4JmahYT0zSRU=";
> +  vendorHash = "sha256-iVDkYXXR2pXlUVywPgVRNMORxOOEhAmzpSM0xqSQMSQ=";
> +
> +  patches = [
> +    # patch out debug.ReadBuidlInfo since version information is not available with buildGoModule

I removed the linker variable upstream because debug.ReadBuildInfo now stamps the version from the VCS, but didn't realize it'd break packagers. Kinda obvious in retrospect, sorry. Will make v1.3.1 with Version again.
