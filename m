From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {hister,nixos/hister,nixosTests.hister}: init at 0.17.0
Date: Thu, 13 Aug 2026 08:51:34 +0000
Message-ID: <512162.rc3773837864@nixpkgs.nixlore.dev>
In-Reply-To: <512162.rc3773182023@nixpkgs.nixlore.dev>
References: <512162@nixpkgs.nixlore.dev> <512162.rc3773182023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512162#discussion_r3773837864
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hister.nix b/nixos/modules/services/web-apps/hister.nix
> @@ -0,0 +1,220 @@
> [...]
> +      description = "Hister web history service";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      environment = histerEnv;
> +
> +      serviceConfig = {
> +        ExecStartPre = lib.mkIf hasConfig "${pkgs.coreutils}/bin/install -D -m 0640 ${runtimeConfigSource} ${runtimeConfig}";

I honestly couldn't remember why I did this at first since the PR has been open for a good bit

I went through the older revs and found that Hister creates `tui.yaml` next to the main config

I added the copy so it could create that file when the config came from the Nix store. The main config itself doesn't need to be writable though, so I switched to a read-only bind mount
