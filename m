From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electrum: fix building, update 4.6.0 -> 4.6.2
Date: Sun, 02 Nov 2025 19:17:05 +0000
Message-ID: <456881.rc2484963432@nixpkgs.nixlore.dev>
In-Reply-To: <456881.patch.b80435486ea0@nixpkgs.nixlore.dev>
References: <456881@nixpkgs.nixlore.dev> <456881.patch.b80435486ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456881#discussion_r2484963432
X-GitHub-Login: SuperSandro2000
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

```suggestion
```
upstream often writes wheel into here but we really don't need it.
