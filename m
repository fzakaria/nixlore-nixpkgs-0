From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: use kernel suspend notifiers if available
Date: Fri, 06 Mar 2026 20:46:16 +0000
Message-ID: <497206.rc2897787741@nixpkgs.nixlore.dev>
In-Reply-To: <497206.patch.2e727397a654@nixpkgs.nixlore.dev>
References: <497206@nixpkgs.nixlore.dev> <497206.patch.2e727397a654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497206#discussion_r2897787741
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -20,6 +20,7 @@ let
>    busIDType = lib.types.strMatching "([[:print:]]+:[0-9]{1,3}(@[0-9]{1,10})?:[0-9]{1,2}:[0-9])?";
>    ibtSupport = useOpenModules || (nvidia_x11.ibtSupport or false);
>    settingsFormat = pkgs.formats.keyValue { };
> +  kernelSuspendNotifier = useOpenModules && lib.versionAtLeast nvidia_x11.version "595";

Its probably fine to enable this by default for the newer driver, but it should probably be overridable through an option in case it causes problems
