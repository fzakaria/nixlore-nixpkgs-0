From: "pjrm" <pjrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sure: init nixos module
Date: Sun, 16 Aug 2026 18:48:52 +0000
Message-ID: <532586.rc3792558350@nixpkgs.nixlore.dev>
In-Reply-To: <532586.rc3789676162@nixpkgs.nixlore.dev>
References: <532586@nixpkgs.nixlore.dev> <532586.rc3789676162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532586#discussion_r3792558350
X-GitHub-Login: pjrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sure.nix b/nixos/modules/services/web-apps/sure.nix
> @@ -0,0 +1,581 @@
> [...]
> +
> +      statePath = lib.mkOption {
> +        description = "Path where Sure stores its state.";
> +        type = lib.types.str;
> +        default = "/var/lib/sure";
> +      };
> +
> +      automaticMigrations = lib.mkOption {

I was following a pattern I’d seen in a previous package (Dawarich), but you’re right. The application might be broken if the migration hasn’t been applied. I've made this required.
