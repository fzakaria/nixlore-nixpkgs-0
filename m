From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-uml: fix build on linux and darwin
Date: Fri, 07 Nov 2025 16:33:59 +0000
Message-ID: <457905.rc2504481735@nixpkgs.nixlore.dev>
In-Reply-To: <457905.patch.c5a9d8c4b952@nixpkgs.nixlore.dev>
References: <457905@nixpkgs.nixlore.dev> <457905.patch.c5a9d8c4b952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457905#discussion_r2504481735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clang-uml/package.nix b/pkgs/by-name/cl/clang-uml/package.nix
> @@ -17,15 +17,19 @@
> [...]
>      owner = "bkryza";
>      repo = "clang-uml";
>      rev = finalAttrs.version;
> -    hash = "sha256-mY6kJnwWLgCeKXSquNTxsnr4S3bKwedgiRixzyLWTK8=";
> +    hash = "sha256-hGjLOyduTc+yOQhO5gDKNfY0fDvbUfvF0FrdjrDheyw=";
>    };
>  
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [

```suggestion
  patches = [
```
would be good to notice early on when updating on linux if the patch still applies
