From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ansible: 2.19.4 -> 2.20.0
Date: Fri, 07 Nov 2025 19:48:59 +0000
Message-ID: <458928.rc2505232278@nixpkgs.nixlore.dev>
In-Reply-To: <458928.rc2501520857@nixpkgs.nixlore.dev>
References: <458928@nixpkgs.nixlore.dev> <458928.rc2501520857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458928#discussion_r2505232278
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6057,8 +6057,17 @@ with pkgs;
> [...]
>    anybadge = with python3Packages; toPythonApplication anybadge;
>  
> -  ansible = ansible_2_19;
> -  ansible_2_19 = python3Packages.toPythonApplication python3Packages.ansible-core;
> +  ansible = ansible_2_20;
> +  ansible_2_20 = python3Packages.toPythonApplication python3Packages.ansible-core;
> +  ansible_2_19 = python3Packages.toPythonApplication (
> +    python3Packages.ansible-core.overridePythonAttrs (oldAttrs: rec {

I would add a package `ansible_2_19` under `pkgs/by-name` that copies the expression for ansible-core instead of using overridePythonAttrs.
And yeah, consider removing old versions that we don't need anymore. Why do we keep them around rather than having downstream users do the overriding themselves if they absolutely have to?
