From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Mon, 01 Dec 2025 21:30:52 +0000
Message-ID: <465963.rc2578770028@nixpkgs.nixlore.dev>
In-Reply-To: <465963.patch.f8ba1757c62d@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev> <465963.patch.f8ba1757c62d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#discussion_r2578770028
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -15,6 +15,8 @@ let
>      mkPackageOption
>      ;
>    settingsFormat = pkgs.formats.ini { };
> +  pluginPaths = lib.concatMap (p: p.passthru.cockpitPath) cfg.plugins;
> +  cockpitPkg = cfg.package.override { extraSessionPaths = pluginPaths; };

Personally I disagree with the approach of rebuilding cockpit every time a plugin is added.

Maybe instead, a runtime path like `/etc/cockpit-path` (or another) could be prepended to `default_session_path` which then, at runtime, gets set to the result of a `pkgs.buildEnv` with the plugins?

(While we are here, the session path should probably have Cockpit itself added as well, e.g. using `$out` or `${placeholder "out"}` or similar)
