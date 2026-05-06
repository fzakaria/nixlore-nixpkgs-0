From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --elevate={sudo,run0} and polkit-stdin-agent
Date: Wed, 06 May 2026 18:13:53 +0000
Message-ID: <512018.rc3196594818@nixpkgs.nixlore.dev>
In-Reply-To: <512018.patch.c30b2c06d953@nixpkgs.nixlore.dev>
References: <512018@nixpkgs.nixlore.dev> <512018.patch.c30b2c06d953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512018#discussion_r3196594818
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/elevate.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/elevate.py
> @@ -0,0 +1,492 @@
> [...]
> +from dataclasses import dataclass, field, replace
> +from enum import Enum
> +from pathlib import Path, PurePosixPath
> +from typing import ClassVar, Final, Literal, Self, override
> +
> +# --- shared primitive types -------------------------------------------------
> +# Kept here (rather than in process.py) so that elevators can build remote
> +# argvs without a circular import.

Personal preference but I think those comments (that help organize the things inside a file) can be removed.
