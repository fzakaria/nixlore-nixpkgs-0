From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {swt,tuxguitar}: several small fixes
Date: Sun, 16 Nov 2025 19:44:31 +0000
Message-ID: <462254.rc2532187271@nixpkgs.nixlore.dev>
In-Reply-To: <462254.patch.7be3e730fdbd@nixpkgs.nixlore.dev>
References: <462254@nixpkgs.nixlore.dev> <462254.patch.7be3e730fdbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462254#discussion_r2532187271
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swt/package.nix b/pkgs/by-name/sw/swt/package.nix
> @@ -11,8 +11,8 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "swt";
> -  version = "4.34";
> -  fullVersion = "${finalAttrs.version}-202411201800";
> +  version = "4.38M3";
> +  fullVersion = "S-${finalAttrs.version}-202511140540";

Non-blocking, but we could make it so that there's only one version attribute to override:

```suggestion
  version = builtins.elemAt (lib.splitString "-" finalAttrs.fullVersion) 1;
  fullVersion = "S-4.38M3-202511140540";
```
