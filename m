From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/watt: add extraFlags option
Date: Thu, 29 Oct 2026 17:27:22 +0000
Message-ID: <577192.rc4415682420@nixpkgs.nixlore.dev>
In-Reply-To: <577192.rc4413091250@nixpkgs.nixlore.dev>
References: <577192@nixpkgs.nixlore.dev> <577192.rc4413091250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577192#discussion_r4415682420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/watt.nix b/nixos/modules/services/hardware/watt.nix
> @@ -59,7 +70,7 @@ in
>        conflicts = map (service: "${service}.service") conflictingServices;
>        serviceConfig = {
>          WorkingDirectory = "";
> -        ExecStart = getExe cfg.package;
> +        ExecStart = "${getExe cfg.package} ${concatStringsSep " " cfg.extraFlags}";

This is no argument, just because another module has the same issue.

Also doing such things treewide is always risky, as there are always 5% of things that are slightly more complicated and that maybe create regressions, etc. pp., hence it is always preferred that people familiar with the software and that can really test it carry out such changes and do that before treewide clean ups hit the tree.
