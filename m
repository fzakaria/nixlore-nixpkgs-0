From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/vellum: fix missing attribute on empty settings
Date: Tue, 13 Oct 2026 04:57:42 +0000
Message-ID: <555427.rc4254880845@nixpkgs.nixlore.dev>
In-Reply-To: <555427.patch.6b67763b7255@nixpkgs.nixlore.dev>
References: <555427@nixpkgs.nixlore.dev> <555427.patch.6b67763b7255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555427#discussion_r4254880845
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/vellum.nix b/nixos/modules/services/wayland/vellum.nix
> @@ -6,22 +6,20 @@
> [...]
>      mkOption
>      mkPackageOption
>      ;
> -  inherit (lib.types) separatedString;
>  
>    toml = pkgs.formats.toml { };
>  in
>  {

```suggestion
{
  imports = [ (lib.mkRenamedOptionModule [ "programs" "vellum" ] [ "services" "vellum" ]) ];

```
just one small ask, and then i'm happy to merge. this should give folks a good migration from the old programs.* name to the services.* name.
