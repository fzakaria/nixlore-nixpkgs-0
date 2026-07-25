From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modular-services: add portable `process.environment`
Date: Sat, 25 Jul 2026 00:37:27 +0000
Message-ID: <518860.rc3648915333@nixpkgs.nixlore.dev>
In-Reply-To: <518860.rc3648887158@nixpkgs.nixlore.dev>
References: <518860@nixpkgs.nixlore.dev> <518860.rc3648887158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518860#discussion_r3648915333
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
> @@ -1,3 +1,9 @@
> +# Non-module arguments
> +# These are separate from the module arguments to avoid implicit dependencies.
> +# This makes service modules self-contained, allowing mixing of Nixpkgs versions.
> +{ pkgs }:

Is the only use of `pkgs` unsetting environment variables with `pkgs.execline` in generated systemd units? Can `UnsetEnvironment=` be used?
