From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/run0: add options for persistent authentication
Date: Tue, 23 Jun 2026 06:39:22 +0000
Message-ID: <533341.rc3457560541@nixpkgs.nixlore.dev>
In-Reply-To: <533341.patch.498aab6ea8d5@nixpkgs.nixlore.dev>
References: <533341@nixpkgs.nixlore.dev> <533341.patch.498aab6ea8d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533341#discussion_r3457560541
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
> @@ -67,13 +74,24 @@ in
> [...]
> +          (optionalString (!cfg.wheelNeedsPassword) ''
> +            polkit.addRule(function(action, subject) {
> +              if (action.id == "org.freedesktop.systemd1.manage-units" && subject.isInGroup("wheel")) {
> +                return polkit.Result.YES;
> +              }
> +            });
> +          '')
> +          (optionalString (cfg.persistentAuth.enable || cfg.persistentAuth.enableRemote) ''

```suggestion
          (optionalString cfg.persistentAuth.enable ''
```
Imo setting `security.run0.persistentAuth.enable = false` should disable persistent auth. Overriding that if remote is set seems unintuitive to me.
