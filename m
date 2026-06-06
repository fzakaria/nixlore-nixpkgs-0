From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fleet-{desktop,orbit}: init at 1.55.0
Date: Sat, 06 Jun 2026 21:11:43 +0000
Message-ID: <525702.rc3368240886@nixpkgs.nixlore.dev>
In-Reply-To: <525702.patch.7e52e1b78e19@nixpkgs.nixlore.dev>
References: <525702@nixpkgs.nixlore.dev> <525702.patch.7e52e1b78e19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525702#discussion_r3368240886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/orbit.nix b/nixos/modules/services/monitoring/orbit.nix
> @@ -0,0 +1,191 @@
> [...]
> +      path = lib.optionals cfg.desktop.enable [
> +        "${lib.dirOf config.security.wrapperDir}"
> +        pkgs.coreutils
> +        pkgs.systemd
> +      ];
> +
> +      serviceConfig = {
> +        ExecStart = "${cfg.orbitPackage}/bin/orbit";

```suggestion
        ExecStart = lib.getExe cfg.orbitPackage;
```
