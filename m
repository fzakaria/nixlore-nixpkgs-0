From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: Patch to ensure compatibility with pandoc <3.8
Date: Sun, 27 Sep 2026 15:03:40 +0000
Message-ID: <557907.rc4115820963@nixpkgs.nixlore.dev>
In-Reply-To: <557907@nixpkgs.nixlore.dev>
References: <557907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557907#discussion_r4115820963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarto/package.nix b/pkgs/by-name/qu/quarto/package.nix
> @@ -78,6 +78,12 @@ stdenv.mkDerivation (finalAttrs: {
>    # libgcc_s.so.1 for the retained typst-gather and deno_dom binaries
>    ++ lib.optionals stdenv.hostPlatform.isLinux [ (stdenv.cc.cc.libgcc or null) ];
>  
> +  # Patches quarto to use older API's from pandoc 3.7
> +  # Quarto upstream is built against, and expects pandoc 3.8+ .
> +  patches = lib.optionals (lib.versionOlder pandoc.version "3.8") [

```suggestion
  patches = [
```
This should break, so that we remove the patch when the time comes.
