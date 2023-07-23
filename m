From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Sun, 23 Jul 2023 22:30:43 +0000
Message-ID: <238557.rc1271569116@nixpkgs.nixlore.dev>
In-Reply-To: <238557.patch.930af89577aa@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev> <238557.patch.930af89577aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#discussion_r1271569116
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -10,236 +10,292 @@ let
> [...]
> +    let
> +      installerTools = lib.filterAttrs (_: tool: tool.enable) config.system.installerTools.tools;
> +    in
> +    lib.mkIf (config.nix.enable && !config.system.disableInstallerTools) {
> +
> +      system.installerTools.tools = {
> +        nixos-build-vms = {
> +          enable = true;

Why not `programs.nixos-build-vms`?
These are perfectly normal "user" commands that you might as well get from `nix shell` are whatever; no need to treat categorize them differently.
