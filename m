From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electrum: fix building, update 4.6.0 -> 4.6.2
Date: Fri, 07 Nov 2025 19:31:33 +0000
Message-ID: <456881.rc2505156963@nixpkgs.nixlore.dev>
In-Reply-To: <456881.rc2484963432@nixpkgs.nixlore.dev>
References: <456881@nixpkgs.nixlore.dev> <456881.rc2484963432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456881#discussion_r2505156963
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
> @@ -22,15 +23,26 @@ let
> [...]
> -    hash = "sha256-aQqZXyfqFgc1j2r836eaaayOmSzDijHlYXmF+OBw418=";
> +    hash = "sha256-ZrwzAeeMNrs6KzLGDg5oBF7E+GGLYCVczO6R18TKRuE=";
>    };
>  
> -  build-system = [ protobuf ] ++ lib.optionals enableQt [ wrapQtAppsHook ];
> +  build-system = with python3.pkgs; [
> +    setuptools
> +    wheel

Removed `wheel`. It works without it as well.
