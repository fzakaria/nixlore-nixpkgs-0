From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init
Date: Fri, 12 Dec 2025 09:40:39 +0000
Message-ID: <462287.rc2613574589@nixpkgs.nixlore.dev>
In-Reply-To: <462287.patch.911e4c6578a3@nixpkgs.nixlore.dev>
References: <462287@nixpkgs.nixlore.dev> <462287.patch.911e4c6578a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462287#discussion_r2613574589
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,256 @@
> [...]
> +    systemd.tmpfiles.settings."10-librechat"."${cfg.dataDir}".d = {
> +      mode = "0755";
> +      inherit (cfg) user group;
> +    };
> +
> +    systemd.services.librechat = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "tmpfiles.target" ];

If `enableLocalDB` is enabled, we should also require `mongodb.service` here
