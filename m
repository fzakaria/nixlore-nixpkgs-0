From: "Ladas552" <Ladas552@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/watt: add extraFlags option
Date: Thu, 29 Oct 2026 14:04:16 +0000
Message-ID: <577192.rc4413310395@nixpkgs.nixlore.dev>
In-Reply-To: <577192.rc4413091250@nixpkgs.nixlore.dev>
References: <577192@nixpkgs.nixlore.dev> <577192.rc4413091250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577192#discussion_r4413310395
X-GitHub-Login: Ladas552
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

Didn't know. I took this from syncthing module, so they have the same issue. If you may spend your time, please make a treewide change for using escapeSystemdExecArgs in services. This is greatly appreciated. Cheers
