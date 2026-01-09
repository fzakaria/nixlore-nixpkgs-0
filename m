From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/ncps: Add support for S3, PostgreSQL and Redis
Date: Fri, 09 Jan 2026 08:39:54 +0000
Message-ID: <475423.rc2675322670@nixpkgs.nixlore.dev>
In-Reply-To: <475423.patch.5ab49ddaa444@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev> <475423.patch.5ab49ddaa444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423#discussion_r2675322670
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
> @@ -49,24 +91,59 @@ let
> [...]
>    options = {
>      services.ncps = {
>        enable = lib.mkEnableOption "ncps: Nix binary cache proxy service implemented in Go";
>  
> -      package = lib.mkPackageOption pkgs "ncps" { };
> +      analytics.reporting.enable = lib.mkOption {
> +        type = lib.types.bool;
> +        default = true;

I'm perfectly fine with having analytics enabled by default and I think they are useful but FYI I remember a discussion somewhere (can't find it) where a few people weren't super happy. Or perhaps they were just discussing about adding an option for disabling all the analytics by all the services by default (can't find this hypothetical option neither, so probably it has never been implemented).

Feel free to completely ignore this comment.
