From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] man-pages: 6.16 -> 6.17, split outputs, add passthru test
Date: Sun, 01 Mar 2026 00:36:03 +0000
Message-ID: <490910.rc2868070452@nixpkgs.nixlore.dev>
In-Reply-To: <490910.patch.ece35c6a79ef@nixpkgs.nixlore.dev>
References: <490910@nixpkgs.nixlore.dev> <490910.patch.ece35c6a79ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490910#discussion_r2868070452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/man-pages/package.nix b/pkgs/by-name/ma/man-pages/package.nix
> @@ -24,13 +38,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  enableParallelBuilding = true;
>    doInstallCheck = true;
>  
>    makeFlags = [
>      "-R"
>      "VERSION=${finalAttrs.version}"
>      "prefix=${placeholder "out"}"
> +    "bindir=${placeholder "bin"}/bin"

```suggestion
    "bindir=${placeholder "out"}/bin"
```
