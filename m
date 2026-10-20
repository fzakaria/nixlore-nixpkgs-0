From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/river: init, kwm: init at 0.3.0, kwim: init at 0.2.0
Date: Tue, 20 Oct 2026 17:12:48 +0000
Message-ID: <550395.rc4327933963@nixpkgs.nixlore.dev>
In-Reply-To: <550395.rc4321624037@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev> <550395.rc4321624037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395#discussion_r4327933963
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/kwm.nix b/nixos/modules/programs/wayland/kwm.nix
> @@ -0,0 +1,56 @@
> [...]
> +    package = lib.mkPackageOption pkgs "kwm" {
> +      example = ''
> +        pkgs.kwm.override {
> +          conf = ./config.zon;
> +        }
> +      '';
> +    };
> +    withUWSM = lib.mkEnableOption "uwsm (Unified Wayland Session Manager) to run river without a display manager, activating `graphical-session.target` for the portal and XDG autostart services";

Reworded it to "starting river through uwsm (Unified Wayland Session Manager), which works without a display manager …", since uwsm starts river, which then runs kwm.
