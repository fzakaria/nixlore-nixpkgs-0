From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/less: refactor PAGER out of nixos/environment
Date: Thu, 29 Oct 2026 12:13:53 +0000
Message-ID: <580229.rc4412158126@nixpkgs.nixlore.dev>
In-Reply-To: <580229.patch.20eadd4c60de@nixpkgs.nixlore.dev>
References: <580229@nixpkgs.nixlore.dev> <580229.patch.20eadd4c60de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580229#discussion_r4412158126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/less.nix b/nixos/modules/programs/less.nix
> @@ -119,11 +124,12 @@ in
>      };
>    };
>  
> -  config = lib.mkIf cfg.enable {
> +  config = lib.mkIf (cfg.enable || cfg.defaultPager) {

```suggestion
  config = lib.mkIf cfg.enable {
```
