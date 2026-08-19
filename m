From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zellij: add service
Date: Wed, 19 Aug 2026 17:12:09 +0000
Message-ID: <446117.rc3815151910@nixpkgs.nixlore.dev>
In-Reply-To: <446117.patch.cf216f1fa5c6@nixpkgs.nixlore.dev>
References: <446117@nixpkgs.nixlore.dev> <446117.patch.cf216f1fa5c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446117#discussion_r3815151910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/zellij.nix b/nixos/modules/services/misc/zellij.nix
> @@ -0,0 +1,134 @@
> [...]
> +    '';
> +
> +    programs.fish.interactiveShellInit = lib.mkIf cfg.enableFishIntegration ''
> +      eval (${lib.getExe cfg.package} setup --generate-auto-start fish | string collect)
> +    '';
> +
> +    systemd.user.services.zellij-web = lib.mkIf cfg.web.enable {
> +      after = lib.lists.optional (options ? age && options.age.secrets != { }) "agenix.service";

```suggestion
```
That should not be part of nixpkgs
