From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/displayManager: replace ad-hoc type // { check } overrides
Date: Fri, 29 May 2026 23:05:55 +0000
Message-ID: <525738.rc3327327515@nixpkgs.nixlore.dev>
In-Reply-To: <525738.patch.e26bb57b735d@nixpkgs.nixlore.dev>
References: <525738@nixpkgs.nixlore.dev> <525738.patch.e26bb57b735d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525738#discussion_r3327327515
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
> @@ -101,16 +101,7 @@ in
>        };
>  
>        defaultSession = lib.mkOption {
> -        type = lib.types.nullOr lib.types.str // {
> -          description = "session name";

The custom description probably ought to be preserved. Although it should be specific to the `str`, so we get "null or session name" instead of just "session name".

```nix
type = lib.types.nullOr (lib.types.str // {
  description = "session name";
});
```
