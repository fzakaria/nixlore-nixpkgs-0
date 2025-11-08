From: "HarisDotParis" <HarisDotParis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ansible: 2.19.4 -> 2.20.0
Date: Sat, 08 Nov 2025 18:14:57 +0000
Message-ID: <458928.rc2507052228@nixpkgs.nixlore.dev>
In-Reply-To: <458928.rc2501520857@nixpkgs.nixlore.dev>
References: <458928@nixpkgs.nixlore.dev> <458928.rc2501520857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458928#discussion_r2507052228
X-GitHub-Login: HarisDotParis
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

Ansible and ansible-core are currently part of `pkgs/development/python-modules`, also I myself am not sure how to do this as I want to reuse code but create a new package, right? Do you know of some good blueprint for the changes necessary?
