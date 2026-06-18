From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/polkit: add RFC42 settings
Date: Thu, 18 Jun 2026 12:05:26 +0000
Message-ID: <532954.rc3435612469@nixpkgs.nixlore.dev>
In-Reply-To: <532954.patch.5e0c3907aa76@nixpkgs.nixlore.dev>
References: <532954@nixpkgs.nixlore.dev> <532954.patch.5e0c3907aa76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532954#discussion_r3435612469
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/polkit.nix b/nixos/modules/security/polkit.nix
> @@ -83,94 +94,114 @@ in
> [...]
> +        ''
> +          polkit.addAdminRule(function(action, subject) {
> +            return [${lib.concatStringsSep ", " (map (i: "\"${i}\"") cfg.adminIdentities)}];
> +          });
> +        ''
> +        (optionalString (cfg.persistentAuth.enable || cfg.persistentAuth.enableRemote) ''
> +          polkit.addRule(function(action, subject) {
> +            if (action.id == "org.freedesktop.systemd1.manage-units" && subject.active ${

this matches systemd `manage-units` used by run0, and therefore it should be going in the run0 module imo
