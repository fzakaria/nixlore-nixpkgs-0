From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/polkit: add RFC42 settings
Date: Thu, 18 Jun 2026 12:08:07 +0000
Message-ID: <532954.rc3435628307@nixpkgs.nixlore.dev>
In-Reply-To: <532954.rc3435612469@nixpkgs.nixlore.dev>
References: <532954@nixpkgs.nixlore.dev> <532954.rc3435612469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532954#discussion_r3435628307
X-GitHub-Login: zimward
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

i think it would be fair to alias them, but technically speaking it applies to all systemd requests. though i can see reaching consensus on placing options depending on what action they target
