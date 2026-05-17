From: "AhmedAmrNabil" <AhmedAmrNabil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gpu-screen-recorder: add overlayUI option with UI package
Date: Sun, 17 May 2026 14:31:25 +0000
Message-ID: <519117.rc3254797671@nixpkgs.nixlore.dev>
In-Reply-To: <519117.rc3254714739@nixpkgs.nixlore.dev>
References: <519117@nixpkgs.nixlore.dev> <519117.rc3254714739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519117#discussion_r3254797671
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -24,19 +29,65 @@ in
> [...]
> +        security.wrappers."gsr-global-hotkeys" = {
> +          owner = "root";
> +          group = "root";
> +          capabilities = "cap_setuid+ep";
> +          source = lib.getExe' uiPackage "gsr-global-hotkeys";
> +        };
> +
> +        systemd.user.services."gpu-screen-recorder-ui" = lib.mkIf cfg.ui.autoStart {

I removed the option entirely; it's not needed and would conflict with the app trying to modify its own XDG autostart file since NixOS would have it as a symlink.
