From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ansible: 2.19.4 -> 2.20.0
Date: Sun, 09 Nov 2025 18:55:55 +0000
Message-ID: <458928.rc2508257920@nixpkgs.nixlore.dev>
In-Reply-To: <458928.rc2501520857@nixpkgs.nixlore.dev>
References: <458928@nixpkgs.nixlore.dev> <458928.rc2501520857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458928#discussion_r2508257920
X-GitHub-Login: robsliwi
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

Just thought about a bit and grepped at least through nixpkgs for the usage of the "older" versions and there was none.
We had reports about a [build failure](https://github.com/NixOS/nixpkgs/issues/441244) of `ansible_2_17` in September but we can easily teach how to use "an older version" with overrides, an older commit of nixpkgs, etc.

Let's remove them and see what breaks and if somebody complains. Tried to achieve it with https://github.com/NixOS/nixpkgs/pull/458928/commits/89837eb5ab41f8a5cb840ca0138874b8a7cd19bc but I'm not sure if the commit message fits the scheme. Otherwise I can remove them one by one to increase my commit count :chart_with_upwards_trend: :clown_face:
