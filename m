From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redmine: Fix misleading Ruby version number
Date: Mon, 17 Nov 2025 21:50:57 +0000
Message-ID: <462447.rc2535619418@nixpkgs.nixlore.dev>
In-Reply-To: <462447.patch.bf35113d30b2@nixpkgs.nixlore.dev>
References: <462447@nixpkgs.nixlore.dev> <462447.patch.bf35113d30b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462447#discussion_r2535619418
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
> @@ -80,7 +80,7 @@ in
>        enable = lib.mkEnableOption "Redmine, a project management web application";
>  
>        package = lib.mkPackageOption pkgs "redmine" {
> -        example = "redmine.override { ruby = pkgs.ruby_3_4; }";
> +        example = "redmine.override { ruby = pkgs.ruby_3_3; }";

ruby 3.3 is currently the default. An example for a no-op override doesn't make any sense.

I suggest to revert this PR, because it's clearly not better than before.
