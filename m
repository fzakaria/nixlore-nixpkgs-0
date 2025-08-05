From: "max-privatevoid" <max-privatevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/jitsi: Add missing dependency for breakout rooms
Date: Tue, 05 Aug 2025 17:04:26 +0000
Message-ID: <429837.rc2254878039@nixpkgs.nixlore.dev>
In-Reply-To: <429837.patch.deb236c834d1@nixpkgs.nixlore.dev>
References: <429837@nixpkgs.nixlore.dev> <429837.patch.deb236c834d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429837#discussion_r2254878039
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -231,6 +232,14 @@ in
>  
>    config = mkIf cfg.enable {
>      services.prosody = mkIf cfg.prosody.enable {
> +
> +      # required for muc_breakout_rooms
> +      package = lib.mkDefault (

This is an obvious infinite recursion. Did nobody test this?

```
$ nix eval github:NixOS/nixpkgs/deb236c834d1d1d8da763054e7e7bc9bacf495a8#nixos --apply 'nixos: (nixos { services.jitsi-meet.enable = true; }).config.services.prosody.package'
error:
       … while evaluating the attribute 'value'
         at /nix/store/3kyssai2kxvp6m0j73hdxz1av9wr95in-source/lib/modules.nix:1086:7:
         1085|     // {
         1086|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1087|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `services.prosody.package':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/3kyssai2kxvp6m0j73hdxz1av9wr95in-source/lib/modules.nix:1133:5:
         1132|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1133|     mergedValue =
             |     ^
         1134|       if isDefined then

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at /nix/store/3kyssai2kxvp6m0j73hdxz1av9wr95in-source/lib/modules.nix:1086:7:
         1085|     // {
         1086|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1087|       inherit (res.defsFinal') highestPrio;
```
(https://github.com/NixOS/nixpkgs/commit/deb236c834d1d1d8da763054e7e7bc9bacf495a8)
