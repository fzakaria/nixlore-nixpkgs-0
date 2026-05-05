From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passless: init at 0.11.2
Date: Tue, 05 May 2026 16:09:13 +0000
Message-ID: <516879.rc3189913555@nixpkgs.nixlore.dev>
In-Reply-To: <516879.patch.71e8d361473a@nixpkgs.nixlore.dev>
References: <516879@nixpkgs.nixlore.dev> <516879.patch.71e8d361473a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516879#discussion_r3189913555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/passless.nix b/nixos/modules/programs/passless.nix
> @@ -0,0 +1,74 @@
> [...]
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${lib.getExe pkgs.passless} --config-path ${settingsFile}";
> +        Restart = "on-failure";
> +        RestartSec = "5s";
> +        # Security hardening
> +        # The application already handles its own memory locking and core dump prevention
> +        # but we can add additional systemd protections

There are many more security settings that are usually added 😅
