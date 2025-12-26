From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: 3.1.2-1054 -> 3.1.3-1062
Date: Fri, 26 Dec 2025 21:47:57 +0000
Message-ID: <474422.rc2648696151@nixpkgs.nixlore.dev>
In-Reply-To: <474422.rc2648661558@nixpkgs.nixlore.dev>
References: <474422@nixpkgs.nixlore.dev> <474422.rc2648661558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474422#discussion_r2648696151
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netcoredbg/package.nix b/pkgs/by-name/ne/netcoredbg/package.nix
> @@ -12,17 +12,17 @@
> [...]
> +  build = "1062";
> +  release = "3.1.3";
>    version = "${release}-${build}";
> -  hash = "sha256-WORGZXbq6d3sxGqyG8oZSwcBoVaD3D56t9K6PJoKFsM=";
> +  hash = "sha256-Ci4GwHYTCn7BoEG73WsjxyplCCThSF5uVi39lLVZDXY=";
>  
> -  coreclr-version = "v8.0.16";
> +  coreclr-version = "v8.0.22";

Hmm, ok, I think the issue is that it expects to be able to create files in coreclr source dir, but we pass it as a nix store path, which ofc is read-only.

Should be fixable by using `srcs` and `sourceRoot` properly, like shown here https://discourse.nixos.org/t/how-to-create-package-with-multiple-sources/9308/3
So coreclr should be our second src, `-DCORECLR_DIR` adjusted properly, and the issue should be solved.

In case of problems I should be able to take a look over the weekend.
