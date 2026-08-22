From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 10.0.0 -> 10.0.2
Date: Sat, 22 Aug 2026 18:48:52 +0000
Message-ID: <528118.rc3836755865@nixpkgs.nixlore.dev>
In-Reply-To: <528118.patch.4cf9b0aed347@nixpkgs.nixlore.dev>
References: <528118@nixpkgs.nixlore.dev> <528118.patch.4cf9b0aed347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528118#discussion_r3836755865
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -171,7 +165,7 @@ in
>            "" # override upstream default with an empty ExecStart
>            (builtins.concatStringsSep " " (
>              [
> -              "${cfg.package}/bin/kmscon"
> +              (lib.getExe kmscon)

```suggestion
              (lib.getExe cfg.package)
```
