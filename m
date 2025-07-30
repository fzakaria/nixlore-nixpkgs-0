From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 30 Jul 2025 15:56:44 +0000
Message-ID: <429553.rc2243161493@nixpkgs.nixlore.dev>
In-Reply-To: <429553.patch.ddefab083924@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev> <429553.patch.ddefab083924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#discussion_r2243161493
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/audit.nix b/nixos/tests/audit.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nodes = {
> +    machine =
> +      { lib, pkgs, ... }:
> +      {
> +        security.audit = {
> +          enable = true;
> +          rules = [
> +            "-a always,exit -F exe=${lib.getExe pkgs.hello} -k nixos-test"

```suggestion
            "-a always,exit -F arch=b${if pkgs.stdenv.hostPlatform.is32bit then "32" else "64"} -S exit_group -F exe=${lib.getExe pkgs.hello} -k nixos-test"
```

I suggest filtering only for the exit syscall, or else there will be a LOT of stuff in the logs. `exit_group` will be called only once.
