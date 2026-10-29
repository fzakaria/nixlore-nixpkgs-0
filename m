From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Thu, 29 Oct 2026 07:25:27 +0000
Message-ID: <524420.rc4409692918@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4409692918
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-wings.nix b/nixos/modules/services/misc/pelican-wings.nix
> @@ -0,0 +1,136 @@
> [...]
> +      default = 8080;
> +      description = "Port Wings listens on.";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    virtualisation.docker.enable = mkDefault true;
> +

```suggestion

    systemd.tmpfiles.settings."10-pelican-wings" = {
      "/etc/pelican".d = { };
      "/var/lib/pelican".d = { };
      "/var/log/pelican/install".d = { };
      "/tmp/pelican".d = { };
    };

```

Re: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3788972782 and https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4395315832
