From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: eval more package sets
Date: Fri, 24 Oct 2025 07:57:23 +0000
Message-ID: <446860.rc2459223861@nixpkgs.nixlore.dev>
In-Reply-To: <446860.patch.ca0f1b7b98bf@nixpkgs.nixlore.dev>
References: <446860@nixpkgs.nixlore.dev> <446860.patch.ca0f1b7b98bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446860#discussion_r2459223861
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9323,7 +9329,7 @@ with pkgs;
>    icingaweb2-ipl = callPackage ../servers/icingaweb2/ipl.nix { };
>    icingaweb2-thirdparty = callPackage ../servers/icingaweb2/thirdparty.nix { };
>    icingaweb2 = callPackage ../servers/icingaweb2 { };
> -  icingaweb2Modules = {
> +  icingaweb2Modules = lib.recurseIntoAttrs {

In all-packages, we have `recurseIntoAttrs` in scope and don't need all the `lib.` prefixes here.
