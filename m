From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: fix running with syntax-highlighting
Date: Wed, 14 Oct 2026 23:32:32 +0000
Message-ID: <569134.rc4277389033@nixpkgs.nixlore.dev>
In-Reply-To: <569134.patch.96c4fa13311a@nixpkgs.nixlore.dev>
References: <569134@nixpkgs.nixlore.dev> <569134.patch.96c4fa13311a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569134#discussion_r4277389033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
> @@ -59,6 +59,13 @@ stdenv.mkDerivation (finalAttrs: {
>      finalAttrs.passthru.sources.${stdenv.hostPlatform.system}
>        or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
>  
> +  patches = [
> +    (
> +      assert lib.versionOlder pandoc.version "3.8";

```suggestion
      # This patch should be dropped when pandoc updates to 3.8
      assert lib.versionOlder pandoc.version "3.8";
```
