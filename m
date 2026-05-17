From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gpu-screen-recorder: add overlayUI option with UI package
Date: Sun, 17 May 2026 13:33:07 +0000
Message-ID: <519117.rc3254714739@nixpkgs.nixlore.dev>
In-Reply-To: <519117.patch.790b03919754@nixpkgs.nixlore.dev>
References: <519117@nixpkgs.nixlore.dev> <519117.patch.790b03919754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519117#discussion_r3254714739
X-GitHub-Login: dec05eba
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

systemd service was deprecated a while ago and now conflicts with the programs own autostart (xdg autostart), so this should be removed. The program checks for systemd autostart conflict at startup as part of the migration process. The autostart is managed by the application in its settings. If it needs to be a nix option then it should be an xdg autostart option rather than systemd (~/.config/autostart/gpu-screen-recorder-ui.desktop).
