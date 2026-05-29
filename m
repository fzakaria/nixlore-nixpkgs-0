From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/displayManager: replace ad-hoc type // { check } overrides
Date: Fri, 29 May 2026 23:08:03 +0000
Message-ID: <525738.rc3327334120@nixpkgs.nixlore.dev>
In-Reply-To: <525738.patch.e26bb57b735d@nixpkgs.nixlore.dev>
References: <525738@nixpkgs.nixlore.dev> <525738.patch.e26bb57b735d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525738#discussion_r3327334120
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
> @@ -130,27 +121,9 @@ in
>  
>        sessionPackages = lib.mkOption {
>          type = lib.types.listOf (
> -          lib.types.package
> -          // {
> -            description = "package with provided sessions";

Again, we may want to keep the custom `description`. But we probably don't want `descriptionClass = "noun"`. How about something like:

```nix
lib.types.addCheck lib.types.package (
  p: p ? providedSessions && p.providedSessions != [ ] && lib.all lib.isString p.providedSessions
)
// {
  description = "package with provided sessions";
  descriptionClass = "composite";
}
```
?
