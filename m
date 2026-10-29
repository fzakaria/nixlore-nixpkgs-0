From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/watt: add extraFlags option
Date: Thu, 29 Oct 2026 13:45:23 +0000
Message-ID: <577192.rc4413091250@nixpkgs.nixlore.dev>
In-Reply-To: <577192.patch.030a4f7c604e@nixpkgs.nixlore.dev>
References: <577192@nixpkgs.nixlore.dev> <577192.patch.030a4f7c604e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577192#discussion_r4413091250
X-GitHub-Login: RossSmyth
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

This should really be escaped as well with `escapeSystemdExecArgs`
