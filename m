From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: 3.6.3 -> 4.1.0, build from source
Date: Sat, 03 Oct 2026 18:47:51 +0000
Message-ID: <565131.rc4174396427@nixpkgs.nixlore.dev>
In-Reply-To: <565131.patch.e4891503e4d0@nixpkgs.nixlore.dev>
References: <565131@nixpkgs.nixlore.dev> <565131.patch.e4891503e4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565131#discussion_r4174396427
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fermyon-spin/package.nix b/pkgs/by-name/fe/fermyon-spin/package.nix
> @@ -1,75 +1,90 @@
> [...]
>    '';
> 
>    passthru = {
> -    inherit packageHashes; # needed by updateScript
> -    updateScript = ./update.py;
> +    tests = {
> +      version = testers.testVersion {
> +        package = fermyon-spin;

```suggestion
        package = finalAttrs.finalPackage;
```
