From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.34.0 -> 0.43.1
Date: Fri, 21 Nov 2025 21:09:18 +0000
Message-ID: <458544.rc2550964801@nixpkgs.nixlore.dev>
In-Reply-To: <458544.patch.733d193c29cc@nixpkgs.nixlore.dev>
References: <458544@nixpkgs.nixlore.dev> <458544.patch.733d193c29cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458544#discussion_r2550964801
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -8,23 +8,33 @@
> [...]
>      tag = finalAttrs.version;
> -    hash = "sha256-HPPDsvWEFfh/GNMUPiVjQr28YBBs2DACBGM3cxo5Nx4=";
> +    hash = "sha256-jNQnqiIZHSAzL/6m7AGxGuhFvlOZZLATbm5MX9aReaw=";
>    };
>  
> +  patches = [
> +    ./notebook_test.patch
> +    ./shebang.patch

I would suggest switching to `substituteInPlace --replace-fail` for both these one liners.
