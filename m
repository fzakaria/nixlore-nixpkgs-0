From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pihole-ftl: fix systemd.enableStrictShellChecks, fix block list setup, fix /api/padd?full=true endpoint returning an error
Date: Sun, 15 Nov 2026 13:19:40 +0000
Message-ID: <518878.rc4578547932@nixpkgs.nixlore.dev>
In-Reply-To: <518878.patch.021c5a9e3dc5@nixpkgs.nixlore.dev>
References: <518878@nixpkgs.nixlore.dev> <518878.patch.021c5a9e3dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518878#discussion_r4578547932
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -491,11 +491,18 @@ in
> [...]
> +        source = settingsFile;
> +        user = cfg.user;
> +        group = cfg.group;
> +        mode = "400";
> +      };
> +
> +      "pihole/versions".text = ''
> +        CORE_VERSION=${cfg.piholePackage.src.src.tag}

Reported on Mastodon: https://fosstodon.org/@dantleech/117620446440893581
