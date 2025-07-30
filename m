From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 30 Jul 2025 14:45:23 +0000
Message-ID: <429553.rc2242955576@nixpkgs.nixlore.dev>
In-Reply-To: <429553.patch.774f6ed20342@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev> <429553.patch.774f6ed20342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#discussion_r2242955576
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/audit.nix b/nixos/modules/security/audit.nix
> @@ -110,23 +80,35 @@ in
> [...]
> -      path = [ pkgs.audit ];
> -
>        serviceConfig = {
>          Type = "oneshot";
>          RemainAfterExit = true;
> -        ExecStart = "@${if enabled then startScript else disableScript} audit-start";
> -        ExecStop = "@${stopScript} audit-stop";
> +        ExecStart = "${pkgs.audit}/bin/auditctl -R ${rules}/audit.rules";

Nit:
```suggestion
        ExecStart = "${lib.getExe' pkgs.audit "auditctl"} -R ${rules}/audit.rules";
```
I expect a `getExe'` would be more robust in terms of outputs? Probably not much of a difference, it seems this string conversion correctly infers the use of the `$bin` output, but this kind of string shenanigans always makes me a little uneasy.
