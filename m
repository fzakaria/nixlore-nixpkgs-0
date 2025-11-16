From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Sun, 16 Nov 2025 19:11:11 +0000
Message-ID: <442841.rc2532169806@nixpkgs.nixlore.dev>
In-Reply-To: <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2532169806
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/thumbor.nix b/nixos/modules/services/web-apps/thumbor.nix
> @@ -0,0 +1,169 @@
> [...]
> +
> +    systemd.services.thumbor = {
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig =
> +        let
> +          configFile = settingsFormat.generate "thumbor_config.py" cfg.settings;
> +
> +          startOptions = lib.cli.toGNUCommandLineShell { } {

This name got deprecated a few weeks back, there's a new implementation that works similarly

```suggestion
          startOptions = lib.cli.toCommandLineShellGNU { } {
```
