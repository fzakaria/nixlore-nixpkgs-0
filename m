From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.marimo: 0.15.2 -> 0.19.5
Date: Tue, 11 Nov 2025 21:03:13 +0000
Message-ID: <443053.rc2515809212@nixpkgs.nixlore.dev>
In-Reply-To: <443053.rc2452370921@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev> <443053.rc2452370921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053#discussion_r2515809212
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
> @@ -31,15 +35,27 @@
>    versionCheckHook,
>  }:
>  
> +let
> +  msgspec-m = msgspec.overridePythonAttrs (old: {

No this commit overlaps the namespace, it's still using them `msgspec_m`: https://github.com/marimo-team/marimo/pull/6797/files#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711L51
(and on main https://github.com/marimo-team/marimo/blob/46f671923354325866acec512113e2244398cfc0/pyproject.toml#L51)

 But msgspec itself may have a release soon, I don't know whether we'll maintain our branch (not my call to make and I'm not in the loop). I'll go ahead and just do the pyproject patch in a few hours.
