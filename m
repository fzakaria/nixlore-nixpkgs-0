From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprwhspr-rs: init at 0.3.20
Date: Fri, 13 Feb 2026 10:10:49 +0000
Message-ID: <486473.rc2803402400@nixpkgs.nixlore.dev>
In-Reply-To: <486473.patch.cd5502f94711@nixpkgs.nixlore.dev>
References: <486473@nixpkgs.nixlore.dev> <486473.patch.cd5502f94711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486473#discussion_r2803402400
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/hyprwhspr-rs.nix b/nixos/modules/services/misc/hyprwhspr-rs.nix
> @@ -0,0 +1,47 @@
> [...]
> +      ];
> +      wantedBy = [ "graphical-session.target" ];
> +      partOf = [ "graphical-session.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = lib.getExe cfg.package;
> +        Restart = "on-failure";
> +        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;

Why not loadCredential? If there is a reason please add a comment to clear it up.
